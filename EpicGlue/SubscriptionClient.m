//
// Created by Marek Mikuliszyn on 29/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <CocoaLumberjack/DDLogMacros.h>
#import "SubscriptionClient.h"
#import "Constants.h"
#import "Source.h"
#import "Subscription.h"
#import "APIError.h"
#import "Settings.h"
#import "Analytics.h"
#import "SubscriptionList.h"
#import "Counter.h"
#import "JSONResponse.h"


@implementation SubscriptionClient {

@private
    Counter *_counter;
}

@synthesize counter = _counter;

+ (SubscriptionClient *)instance {
    static SubscriptionClient *_instance = nil;

    @synchronized (self) {
        if (_instance == nil) {
            _instance = [[self alloc] init];
            _instance.counter = [[Counter alloc] initWithValue:0];
        }
    }

    return _instance;
}

- (NSURL *)getURL {
    return [self getURLWithSuffix:@"subscriptions"];
}

- (void)getLists {
    [self GET:[self getURL] onSuccess:^(JSONResponse *json) {
        SubscriptionList *all = [[SubscriptionList alloc] init];
        SubscriptionList *subscriptions = [[SubscriptionList alloc] init];

        // TODO: move most of it to SubscriptionManager
        for (NSDictionary *dict in [json.dict objectForKey:@"data"]) {
            Service *service = [Service fromJSON:dict];
            BOOL isEmpty = NO;

            for (Source *source in [service sources]) {
                if ([source.subscriptions count] == 0) {
                    isEmpty = YES;
                }
            }

            if (!isEmpty) {
                [service.counter addObserver:self forKeyPath:@"value" options:NSKeyValueObservingOptionNew | NSKeyValueObservingOptionOld context:nil];
                [subscriptions addService:service];
            }
            [all addService:service];
        }

        long total = 0;
        for (Service *service in subscriptions.list) {
            long serviceTotal = 0;
            for (Source *src in service.sources) {
                long sourceTotal = 0;
                for (Subscription *sub in src.subscriptions) {
                    long v = [sub.counter.value longValue];

                    sourceTotal += v;
                    serviceTotal += v;
                    total += v;
                }
                src.counter.value = @(sourceTotal);
            }
            service.counter.value = @(serviceTotal);
        }
        self.counter.value = @(total);

        [[NSNotificationCenter defaultCenter] postNotificationName:SubscriptionsDownloadedNotification object:subscriptions];
        [[NSNotificationCenter defaultCenter] postNotificationName:ServicesDownloadedNotification object:all];
    } onFailure:^(APIError *error) {
        DDLogInfo(@"failed %@", error.localizedDescription);
    } notify:nil];
}

- (void)observeValueForKeyPath:(NSString *)keyPath
                      ofObject:(id)object
                        change:(NSDictionary *)change
                       context:(void *)context {
    if ([keyPath isEqualToString:@"value"]) {
        DDLogInfo(@"subscription|changed from %@ to %@", change[NSKeyValueChangeOldKey], change[NSKeyValueChangeNewKey]);

        NSNumber *old = [NSNumber numberWithInt:0];
        if (change[NSKeyValueChangeOldKey] != [NSNull null]) {
            old = (NSNumber *)change[NSKeyValueChangeOldKey];
        }
        NSNumber *new = (NSNumber *)change[NSKeyValueChangeNewKey];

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

@end