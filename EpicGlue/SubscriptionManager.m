//
// Created by Marek Mikuliszyn on 10/09/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "SubscriptionManager.h"
#import "SubscriptionList.h"
#import "Constants.h"
#import "SubscriptionClient.h"
#import "DDLogMacros.h"
#import "Settings.h"
#import "Counter.h"
#import "Service.h"
#import "Source.h"
#import "Subscription.h"


@implementation SubscriptionManager {

@private
    SubscriptionList *_everythingList;
    SubscriptionList *_usersList;
    Counter *_counter;
}

@synthesize everythingList = _everythingList;
@synthesize usersList = _usersList;

@synthesize counter = _counter;

+ (SubscriptionManager *)instance {
    static SubscriptionManager *_instance = nil;

    @synchronized (self) {
        if (_instance == nil) {
            _instance = [[self alloc] init];
            _instance.everythingList = [[SubscriptionList alloc] init];
            _instance.usersList = [[SubscriptionList alloc] init];
            _instance.counter = [[Counter alloc] initWithValue:@0];

            [_instance setNotifications];
        }
    }

    return _instance;
}

#pragma mark Fetch Subscriptions

- (void)fetch {
    [[SubscriptionClient instance] getLists];
}

- (void)parseSubscriptions:(NSDictionary *)json {
    for (NSDictionary *dict in json[@"data"]) {
        Service *service = [Service fromJSON:dict];
        BOOL isEmpty = NO;

        for (Source *source in [service sources]) {
            if ([source.subscriptions count] == 0) {
                isEmpty = YES;
            }
        }

        if (!isEmpty) {
            [service.counter addObserver:[SubscriptionManager instance] forKeyPath:@"value" options:NSKeyValueObservingOptionNew | NSKeyValueObservingOptionOld context:nil];
            [self.usersList addService:service];
        }
        [self.everythingList addService:service];
    }

    long total = 0;
    for (Service *service in self.usersList.list) {
        long serviceTotal = 0;
        for (Source *src in service.sources) {
            long sourceTotal = 0;
            for (Subscription *sub in src.subscriptions) {
                sourceTotal += [sub.counter.value longValue];
            }
            serviceTotal += sourceTotal;
            src.counter.value = @(sourceTotal);
        }
        total += serviceTotal;
        service.counter.value = @(serviceTotal);
    }
    self.counter.value = @(total);
}

- (void)observeValueForKeyPath:(NSString *)keyPath
                      ofObject:(id)object
                        change:(NSDictionary *)change
                       context:(void *)context {
    if ([keyPath isEqualToString:@"value"]) {
//        DDLogInfo(@"subscription|changed from %@ to %@", change[NSKeyValueChangeOldKey], change[NSKeyValueChangeNewKey]);

        NSNumber *old = @0;
        if (change[NSKeyValueChangeOldKey] != [NSNull null]) {
            old = (NSNumber *) change[NSKeyValueChangeOldKey];
        }
        NSNumber *new = (NSNumber *) change[NSKeyValueChangeNewKey];

        if ([old longValue] == [new longValue]) {
            return;
        }

        if ([self.counter.value longValue] == 0) {
//            DDLogInfo(@"everything.value = %ld", [new longValue]);
            self.counter.value = @([new longValue]);
        } else {
//            DDLogInfo(@"everything.value = %ld + (%ld - %ld)", [self.counter.value longValue], [new longValue], [old longValue]);
            self.counter.value = @([self.counter.value longValue] + ([new longValue] - [old longValue]));
        }
    }
}

#pragma mark Counters

- (void)fetchCounters {
    [[SubscriptionClient instance] getCounters];
}

- (void)parseCounters:(NSDictionary *)json {
    // TODO: if updated any counter, reload visible part of right-hand menu

    for (NSNumber *key in [json allKeys]) {
        NSNumber *value = [json objectForKey:key];

        for (Service *service in [[[SubscriptionManager instance] usersList] list]) {
            for (Source *source in service.sources) {
                for (Subscription *subscription in source.subscriptions) {
                    if ([[subscription.subscriptionId stringValue] isEqualToString:key]) {
                        if (![subscription.counter.value isEqualToNumber:value]) {
                            DDLogInfo(@"Rebuilding %@.%@.%@ as %ld != %ld", service.shortName, source.name, subscription.value, [subscription.counter.value longValue], [value longValue]);
                            subscription.counter.value = value;
                        }

                        break;
                    }
                }
            }
        }
    }
}

#pragma mark Notifications

- (void)setNotifications {
    [[NSNotificationCenter defaultCenter] addObserverForName:SubscriptionsDownloadedNotification
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification) {
                                                      DDLogInfo(@"%@", SubscriptionsDownloadedNotification);

                                                      self.usersList = (SubscriptionList *) notification.object;

                                                      [[NSNotificationCenter defaultCenter] postNotificationName:SubscriptionsProcessedNotification object:self.usersList];
                                                  }];

    [[NSNotificationCenter defaultCenter] addObserverForName:ServicesDownloadedNotification
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification) {
                                                      DDLogInfo(@"%@", ServicesDownloadedNotification);

                                                      self.everythingList = (SubscriptionList *) notification.object;

                                                      [[NSNotificationCenter defaultCenter] postNotificationName:ServicesProcessedNotification object:self.usersList];
                                                  }];
}

@end