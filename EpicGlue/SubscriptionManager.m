//
// Created by Marek Mikuliszyn on 10/09/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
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


@implementation SubscriptionManager
{

@private
    SubscriptionList *_everythingList;
    SubscriptionList *_usersList;
    Counter *_counter;
}

@synthesize everythingList = _everythingList;
@synthesize usersList = _usersList;

@synthesize counter = _counter;

+ (SubscriptionManager *) instance
{
    static SubscriptionManager *_instance = nil;

    @synchronized (self)
    {
        if (_instance == nil)
        {
            _instance = [[self alloc] init];
            _instance.everythingList = [[SubscriptionList alloc] init];
            _instance.usersList = [[SubscriptionList alloc] init];
            _instance.counter = [[Counter alloc] initWithValue:@0];

            [_instance setNotifications];
        }
    }

    return _instance;
}

- (void) setNotifications
{
    [[NSNotificationCenter defaultCenter] addObserverForName:ENSubscribeRequest
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification)
                                                  {
                                                      DDLogInfo(@"%@", ENSubscribeRequest);

                                                      if ([notification.object isKindOfClass:[SubscribeRequest class]])
                                                      {
                                                          SubscribeRequest *req = notification.object;
                                                          [[SubscriptionClient instance] subscribeTo:req.sourceId withValue:req.value andProfile:req.profileId];
                                                      }
                                                      else
                                                      {
                                                          DDLogError(@"%@", @"Object is not SubscribeResponse");
                                                      }

                                                  }];

    [[NSNotificationCenter defaultCenter] addObserverForName:ENSubscribeSuccess
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification)
                                                  {
                                                      DDLogInfo(@"%@", ENSubscribeSuccess);
                                                      if ([notification.object isKindOfClass:[SubscribeResponse class]])
                                                      {
//                                                          SubscribeResponse *res = notification.object;
                                                          [[NSNotificationCenter defaultCenter] postNotificationName:ENReloadSubscriptionLists object:nil];
                                                      }
                                                      else
                                                      {
                                                          DDLogError(@"%@", @"Object is not SubscribeResponse");
                                                      }
                                                  }];

    [[NSNotificationCenter defaultCenter] addObserverForName:ENUnsubscribeRequest
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification)
                                                  {
                                                      DDLogInfo(@"%@", ENUnsubscribeRequest);

                                                      if ([notification.object isKindOfClass:[UnsubscribeRequest class]])
                                                      {
                                                          UnsubscribeRequest *req = notification.object;
                                                          [[SubscriptionClient instance] unsubscribe:[req.userSubId unsignedIntegerValue]];
                                                      }
                                                      else
                                                      {
                                                          DDLogError(@"%@", @"Object is not SubscribeResponse");
                                                      }

                                                  }];

    [[NSNotificationCenter defaultCenter] addObserverForName:ENUnsubscribeSuccess
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification)
                                                  {
                                                      DDLogInfo(@"%@", ENUnsubscribeSuccess);
                                                      if ([notification.object isKindOfClass:[UnsubscribeResponse class]])
                                                      {
//                                                          UnsubscribeResponse *res = notification.object;
                                                          [[NSNotificationCenter defaultCenter] postNotificationName:ENReloadSubscriptionLists object:nil];
                                                      }
                                                      else
                                                      {
                                                          DDLogError(@"%@", @"Object is not UnsubscribeResponse");
                                                      }
                                                  }];

    [[NSNotificationCenter defaultCenter] addObserverForName:ENReloadSubscriptionLists
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification)
                                                  {
                                                      DDLogInfo(@"%@", ENReloadSubscriptionLists);
                                                      [[SubscriptionClient instance] getLists];
                                                  }];
}

#pragma mark Fetch Subscriptions

- (void) fetch
{
    [[SubscriptionClient instance] getLists];
}

- (void) parseSubscriptions:(JSONResponse *)json
{
    self.everythingList = [[SubscriptionList alloc] init];
    self.usersList = [[SubscriptionList alloc] init];
    self.counter = [[Counter alloc] initWithValue:@0];

    for (NSDictionary *dict in json.array)
    {
        Service *service = [Service fromJSON:dict];
        int emptyCount = 0;

        for (Source *source in [service sources])
        {
            if ([source.subscriptions count] == 0)
            {
                emptyCount++;
            }
        }

        if (emptyCount != [[service sources] count])
        {
            [service.counter addObserver:[SubscriptionManager instance] forKeyPath:@"value" options:NSKeyValueObservingOptionNew | NSKeyValueObservingOptionOld context:nil];
            [self.usersList addService:service];
        }
        [self.everythingList addService:service];
    }

    long total = 0;
    for (Service *service in self.usersList.list)
    {
        long serviceTotal = 0;
        for (Source *src in service.sources)
        {
            long sourceTotal = 0;
            for (Subscription *sub in src.subscriptions)
            {
                sourceTotal += [sub.counter.value longValue];
            }
            src.counter.value = @(sourceTotal);
            serviceTotal += sourceTotal;
        }
        service.counter.value = @(serviceTotal);
        total += serviceTotal;
    }
    self.counter.value = @(total);

    [[NSNotificationCenter defaultCenter] postNotificationName:SubscriptionsProcessedNotification object:self.usersList];
    [[NSNotificationCenter defaultCenter] postNotificationName:ServicesProcessedNotification object:self.everythingList];
}

- (void) observeValueForKeyPath:(NSString *)keyPath
                       ofObject:(id)object
                         change:(NSDictionary *)change
                        context:(void *)context
{
    if ([keyPath isEqualToString:@"value"])
    {
        NSNumber *old = @0;
        if (change[NSKeyValueChangeOldKey] != [NSNull null])
        {
            old = (NSNumber *) change[NSKeyValueChangeOldKey];
        }
        NSNumber *new = (NSNumber *) change[NSKeyValueChangeNewKey];

        if ([old longValue] == [new longValue])
        {
            return;
        }

        if ([self.counter.value longValue] == 0)
        {
            self.counter.value = @([new longValue]);
        }
        else
        {
            self.counter.value = @([self.counter.value longValue] + ([new longValue] - [old longValue]));
        }
    }
}

#pragma mark Counters

- (void) fetchCounters
{
    [[SubscriptionClient instance] getCounters];
}

- (void) parseCounters:(NSDictionary *)json
{
    BOOL hasUpdated = NO;

    for (NSString *key in [json allKeys])
    {
        NSNumber *value = json[key];

        for (Service *service in [[[SubscriptionManager instance] usersList] list])
        {
            for (Source *source in service.sources)
            {
                for (Subscription *subscription in source.subscriptions)
                {
                    if ([[subscription.subscriptionId stringValue] isEqualToString:key])
                    {
                        if (![subscription.counter.value isEqualToNumber:value])
                        {
                            subscription.counter.value = value;

                            hasUpdated = YES;
                        }

                        break;
                    }
                }
            }
        }
    }

    if (hasUpdated)
    {
        long total = 0;
        for (Service *service in self.usersList.list)
        {
            long serviceTotal = 0;
            for (Source *src in service.sources)
            {
                long sourceTotal = 0;
                for (Subscription *sub in src.subscriptions)
                {
                    sourceTotal += [sub.counter.value longValue];
                }
                src.counter.value = @(sourceTotal);
                serviceTotal += sourceTotal;
            }
            service.counter.value = @(serviceTotal);
            total += serviceTotal;
        }
        self.counter.value = @(total);

        [[NSNotificationCenter defaultCenter] postNotificationName:CountersUpdatedNotification object:nil];
    }
}

@end