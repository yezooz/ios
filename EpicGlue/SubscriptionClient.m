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
#import "Source.h"
#import "ServiceProfile.h"
#import "Payload.h"
#import "UnsubscribeResponse.h"
#import "SubscribeRequest.h"
#import "SubscribeResponse.h"


@implementation SubscriptionClient {

@private

}

+ (SubscriptionClient *)instance {
    static SubscriptionClient *_instance = nil;

    @synchronized (self) {
        if (_instance == nil) {
            _instance = [[self alloc] init];
        }
    }

    return _instance;
}

- (void)getLists {
    [self GET:[self getURLWithSuffix:@"subscriptions"] onSuccess:^(JSONResponse *json) {
        [[SubscriptionManager instance] parseSubscriptions:json];
    } onFailure:^(APIError *error) {
        DDLogInfo(@"failed %@", error.localizedDescription);
    }];
}

- (void)getCounters {
    [self GET:[self getURLWithSuffix:@"subscriptions/count"] onSuccess:^(JSONResponse *json) {
        [[SubscriptionManager instance] parseCounters:json.dict];
    } onFailure:^(APIError *error) {
        DDLogInfo(@"failed %@", error.localizedDescription);
    }];
}

- (void)subscribeTo:(NSNumber *)source {
    [self subscribeTo:source withValue:nil andProfile:nil];
}

- (void)subscribeTo:(NSNumber *)source withValue:(NSString *)value {
    [self subscribeTo:source withValue:value andProfile:nil];
}

- (void)subscribeTo:(NSNumber *)source withValue:(NSString *)value andProfile:(NSNumber *)profile {
    NSMutableDictionary *payloadDict = [@{@"source_id": source} mutableCopy];
    if (value != nil) {
        payloadDict[@"value"] = value;
    }
    if (profile != nil) {
        payloadDict[@"profile_id"] = profile;
    }

    [self PUT:[self getURLWithSuffix:@"subscription"] withPayload:[Payload withDictionary:payloadDict] onSuccess:^(JSONResponse *json) {
        [[NSNotificationCenter defaultCenter] postNotificationName:ENSubscribeSuccess object:[SubscribeResponse fromJSON:json]];
    } onFailure:^(APIError *error) {
        DDLogInfo(@"failed %@", error.localizedDescription);
        [[NSNotificationCenter defaultCenter] postNotificationName:ENSubscribeFailure object:error];
    }];
}

- (void)unsubscribe:(NSUInteger)userSubId {
    [self DELETE:[self getURLWithSuffix:@"subscription"] withPayload:[Payload withDictionary:@{@"id": @(userSubId)}] onSuccess:^(JSONResponse *json) {
        [[NSNotificationCenter defaultCenter] postNotificationName:ENUnsubscribeSuccess object:[UnsubscribeResponse fromJSON:json]];
    } onFailure:^(APIError *error) {
        DDLogInfo(@"failed %@", error.localizedDescription);
        [[NSNotificationCenter defaultCenter] postNotificationName:ENUnsubscribeFailure object:error];
    }];
}

@end