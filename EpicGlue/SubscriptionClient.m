//
// Created by Marek Mikuliszyn on 29/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <CocoaLumberjack/DDLogMacros.h>
#import "SubscriptionClient.h"
#import "APIError.h"
#import "Settings.h"
#import "Counter.h"
#import "JSONResponse.h"
#import "SubscriptionManager.h"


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

- (void)getLists {
    [self   GET:[self getURLWithSuffix:@"subscriptions"] onSuccess:^(JSONResponse *json) {
        [[SubscriptionManager instance] parseSubscriptions:json.dict];
    } onFailure:^(APIError *error) {
        DDLogInfo(@"failed %@", error.localizedDescription);
    }    notify:nil];
}

- (void)getCounters {
    [self   GET:[self getURLWithSuffix:@"subscriptions/count"] onSuccess:^(JSONResponse *json) {
        [[SubscriptionManager instance] parseCounters:json.dict];
    } onFailure:^(APIError *error) {
        DDLogInfo(@"failed %@", error.localizedDescription);
    }    notify:nil];
}

@end