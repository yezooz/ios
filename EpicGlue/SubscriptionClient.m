//
// Created by Marek Mikuliszyn on 29/08/15.
// Copyright (c) 2015-16 OnlyEpicApps. All rights reserved.
//

#import "SubscriptionClient.h"
#import "APIError.h"
#import "Settings.h"
#import "JSONResponse.h"
#import "SubscriptionManager.h"
#import "Payload.h"
#import "UnsubscribeResponse.h"
#import "SubscribeResponse.h"


@implementation SubscriptionClient {

}

+ (instancetype)instance {
    static SubscriptionClient *_instance = nil;
    static dispatch_once_t once;

    dispatch_once(&once, ^{
        _instance = [[self alloc] init];
    });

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

- (void)subscribeTo:(NSInteger)source {
    [self subscribeTo:source withValue:nil andProfile:0];
}

- (void)subscribeTo:(NSInteger)source withValue:(NSString *)value {
    [self subscribeTo:source withValue:value andProfile:0];
}

- (void)subscribeTo:(NSInteger)source withValue:(NSString *)value andProfile:(NSInteger)profile {
    NSMutableDictionary *payloadDict = [@{@"source_id" : @(source)} mutableCopy];
    if (value != nil) {
        payloadDict[@"value"] = value;
    }
    if (profile != 0) {
        payloadDict[@"profile_id"] = @(profile);
    }

    [[NSNotificationCenter defaultCenter] postNotificationName:ENShowSpinner object:nil];

    [self PUT:[self getURLWithSuffix:@"subscription"] withPayload:[Payload withDictionary:payloadDict] onSuccess:^(JSONResponse *json) {
        [[NSNotificationCenter defaultCenter] postNotificationName:ENSubscribeSuccess object:[SubscribeResponse fromJSON:json]];
        [[NSNotificationCenter defaultCenter] postNotificationName:ENHideSpinner object:nil];
    } onFailure:^(APIError *error) {
        DDLogInfo(@"failed %@", error.localizedDescription);
        [[NSNotificationCenter defaultCenter] postNotificationName:ENSubscribeFailure object:error];
        [[NSNotificationCenter defaultCenter] postNotificationName:ENHideSpinner object:nil];
    }];
}

- (void)unsubscribe:(NSInteger)userSubId {
    [[NSNotificationCenter defaultCenter] postNotificationName:ENShowSpinner object:nil];

    [self DELETE:[self getURLWithSuffix:@"subscription"] withPayload:[Payload withDictionary:@{@"id" : @(userSubId)}] onSuccess:^(JSONResponse *json) {
        [[NSNotificationCenter defaultCenter] postNotificationName:ENUnsubscribeSuccess object:[UnsubscribeResponse fromJSON:json]];
        [[NSNotificationCenter defaultCenter] postNotificationName:ENHideSpinner object:nil];
    }  onFailure:^(APIError *error) {
        DDLogInfo(@"failed %@", error.localizedDescription);
        [[NSNotificationCenter defaultCenter] postNotificationName:ENUnsubscribeFailure object:error];
        [[NSNotificationCenter defaultCenter] postNotificationName:ENHideSpinner object:nil];
    }];
}

@end