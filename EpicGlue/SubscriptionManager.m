//
// Created by Marek Mikuliszyn on 10/09/15.
// Copyright (c) 2015-16 OnlyEpicApps. All rights reserved.
//

#import "SubscriptionManager.h"
#import "SubscriptionList.h"
#import "SubscriptionClient.h"
#import "Counter.h"
#import "Service.h"
#import "Source.h"
#import "Subscription.h"
#import "Constants.h"
#import "JSONResponse.h"
#import "DDLogMacros.h"
#import "Settings.h"
#import "SubscribeResponse.h"
#import "SubscribeRequest.h"
#import "UnsubscribeRequest.h"
#import "UnsubscribeResponse.h"
#import "HUDNotification.h"


@implementation SubscriptionManager

+ (instancetype)instance {
    static SubscriptionManager *_instance = nil;
    static dispatch_once_t once;

    dispatch_once(&once, ^{
        _instance = [[self alloc] init];
        _instance.everythingList = [[SubscriptionList alloc] init];
        _instance.usersList = [[SubscriptionList alloc] init];
        _instance.counter = [[Counter alloc] initWithValue:0];

        [_instance setNotifications];
    });

    return _instance;
}

- (void)setNotifications {
    [[NSNotificationCenter defaultCenter] addObserverForName:ENSubscribeRequest
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification) {
                                                      DDLogInfo(@"%@", ENSubscribeRequest);

                                                      if ([notification.object isKindOfClass:[SubscribeRequest class]]) {
                                                          SubscribeRequest *req = notification.object;
                                                          [[SubscriptionClient instance] subscribeTo:req.sourceId withValue:req.value andProfile:req.profileId];
                                                      }
                                                      else {
                                                          DDLogError(@"%@", @"Object is not SubscribeResponse");
                                                      }

                                                  }];

    [[NSNotificationCenter defaultCenter] addObserverForName:ENSubscribeSuccess
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification) {
                                                      DDLogInfo(@"%@", ENSubscribeSuccess);
                                                      if ([notification.object isKindOfClass:[SubscribeResponse class]]) {
//                                                          SubscribeResponse *res = notification.object;
                                                          [[NSNotificationCenter defaultCenter] postNotificationName:ENReloadSubscriptionLists object:nil];
                                                      }
                                                      else {
                                                          DDLogError(@"%@", @"Object is not SubscribeResponse");
                                                      }
                                                  }];

    [[NSNotificationCenter defaultCenter] addObserverForName:ENUnsubscribeRequest
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification) {
                                                      DDLogInfo(@"%@", ENUnsubscribeRequest);

                                                      if ([notification.object isKindOfClass:[UnsubscribeRequest class]]) {
                                                          UnsubscribeRequest *req = notification.object;
                                                          [[SubscriptionClient instance] unsubscribe:[req.userSubId unsignedIntegerValue]];
                                                      }
                                                      else {
                                                          DDLogError(@"%@", @"Object is not SubscribeResponse");
                                                      }
                                                  }];

    [[NSNotificationCenter defaultCenter] addObserverForName:ENUnsubscribeSuccess
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification) {
                                                      DDLogInfo(@"%@", ENUnsubscribeSuccess);
                                                      if ([notification.object isKindOfClass:[UnsubscribeResponse class]]) {
//                                                          UnsubscribeResponse *res = notification.object;
                                                          [[NSNotificationCenter defaultCenter] postNotificationName:ENReloadSubscriptionLists object:nil];
                                                      }
                                                      else {
                                                          DDLogError(@"%@", @"Object is not UnsubscribeResponse");
                                                      }
                                                  }];

    [[NSNotificationCenter defaultCenter] addObserverForName:ENReloadSubscriptionLists
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification) {
                                                      DDLogInfo(@"%@", ENReloadSubscriptionLists);
                                                      [[SubscriptionClient instance] getLists];
                                                  }];
}

#pragma mark Fetch Subscriptions

// TODO: why noone uses it?
- (void)fetch {
    [[HUDNotification instance] displayMessage:@"Loading Subscriptions"];

    [[SubscriptionClient instance] getLists];
}

- (void)removeCurrentKVO {
    for (Service *service in self.everythingList.list) {
        @try {
            [service.counter removeObserver:[SubscriptionManager instance] forKeyPath:@"value"];
        }
        @catch (id anException) {}

        for (Source *source in service.sources) {
            @try {
                [source.counter removeObserver:[SubscriptionManager instance] forKeyPath:@"value"];
            }
            @catch (id anException) {}

            for (Subscription *subscription in source.subscriptions) {
                @try {
                    [subscription.counter removeObserver:[SubscriptionManager instance] forKeyPath:@"value"];
                }
                @catch (id anException) {}
            }
        }
    }
}

- (void)parseSubscriptions:(JSONResponse *)json {
    SubscriptionList *everythingList = [[SubscriptionList alloc] init];
    SubscriptionList *usersList = [[SubscriptionList alloc] init];
    Counter *counter = [[Counter alloc] initWithValue:0];

    for (NSDictionary *dict in json.array) {
        Service *service = [Service fromJSON:dict];
        NSInteger emptyCount = 0;

        for (Source *source in [service sources]) {
            if ([source.subscriptions count] == 0) {
                emptyCount++;
            }
        }

        if (emptyCount != [[service sources] count]) {
            [service.counter addObserver:[SubscriptionManager instance] forKeyPath:@"value" options:NSKeyValueObservingOptionNew | NSKeyValueObservingOptionOld context:nil];
            [usersList addService:service];
        }
        [everythingList addService:service];
    }

    NSInteger total = 0;
    for (Service *service in usersList.list) {
        NSInteger serviceTotal = 0;
        for (Source *src in service.sources) {
            NSInteger sourceTotal = 0;
            for (Subscription *sub in src.subscriptions) {
                sourceTotal += sub.counter.value;
            }
            src.counter.value = sourceTotal;
            serviceTotal += sourceTotal;
        }
        service.counter.value = serviceTotal;
        total += serviceTotal;
    }
    counter.value = total;

    // Replace current values
    [self removeCurrentKVO];

    self.usersList = usersList;
    self.everythingList = everythingList;
    self.counter = counter;

    [[NSNotificationCenter defaultCenter] postNotificationName:SubscriptionsProcessedNotification object:self.usersList];
    [[NSNotificationCenter defaultCenter] postNotificationName:ServicesProcessedNotification object:self.everythingList];
}

- (void)observeValueForKeyPath:(NSString *)keyPath
                      ofObject:(id)object
                        change:(NSDictionary *)change
                       context:(void *)context {
    if ([keyPath isEqualToString:@"value"]) {
        NSInteger old = 0;
        if (change[NSKeyValueChangeOldKey] != [NSNull null]) {
            old = [change[NSKeyValueChangeOldKey] integerValue];
        }
        NSInteger new = [change[NSKeyValueChangeNewKey] integerValue];

        if (old == new) {
            return;
        }

        if (self.counter.value == 0) {
            self.counter.value = new;
        }
        else {
            self.counter.value = self.counter.value + (new - old);
        }
    }
}

#pragma mark Counters

- (void)fetchCounters {
    [[SubscriptionClient instance] getCounters];
}

- (void)parseCounters:(NSDictionary *)json {
    BOOL hasUpdated = NO;

    for (NSString *key in [json allKeys]) {
        NSInteger value = [json[key] integerValue];

        for (Service *service in [[[SubscriptionManager instance] usersList] list]) {
            for (Source *source in service.sources) {
                for (Subscription *subscription in source.subscriptions) {
                    if (subscription.subscriptionId == [key integerValue]) {
                        if (subscription.counter.value != value) {
                            subscription.counter.value = value;

                            hasUpdated = YES;
                        }

                        break;
                    }
                }
            }
        }
    }

    if (hasUpdated) {
        NSInteger total = 0;
        for (Service *service in self.usersList.list) {
            long serviceTotal = 0;
            for (Source *src in service.sources) {
                long sourceTotal = 0;
                for (Subscription *sub in src.subscriptions) {
                    sourceTotal += sub.counter.value;
                }
                src.counter.value = sourceTotal;
                serviceTotal += sourceTotal;
            }
            service.counter.value = serviceTotal;
            total += serviceTotal;
        }
        self.counter.value = total;

        [[NSNotificationCenter defaultCenter] postNotificationName:CountersUpdatedNotification object:nil];
    }
}

@end