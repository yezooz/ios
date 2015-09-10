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
#import "JSONResponse.h"


@implementation SubscriptionClient {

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

- (NSURL *)getURL {
    return [NSURL URLWithString:[NSString stringWithFormat:@"%@/%@", ApiServer, @"subscriptions"]];
}

- (void)getUserSubscriptions {
//    [self GET:[self getURL] onSuccess:^(JSONResponse *json) {
//        SubscriptionList *list = [[SubscriptionList alloc] init];
//
//        for (NSDictionary *dict in json.dict) {
//            [list addService:[Service fromJSON:dict]];
//        }
//
//        DDLogInfo(@"Added %d subs", [list count]);
//        [[NSNotificationCenter defaultCenter] postNotificationName:SubscriptionsProcessedNotification object:list];
//    } onFailure:^(APIError *error) {
//        DDLogInfo(@"failed %@", error.localizedDescription);
//
//    } notify:nil];

    NSString *filePath = [[NSBundle mainBundle] pathForResource:@"subscriptions" ofType:@"json"];
    NSData *data = [NSData dataWithContentsOfFile:filePath];
    NSArray *json = [NSJSONSerialization JSONObjectWithData:data options:kNilOptions error:nil];

    SubscriptionList *list = [[SubscriptionList alloc] init];
    for (NSDictionary *j in json) {
        NSLog(@"%@", [Service fromJSON:j]);
        
        [list addService:[Service fromJSON:j]];
    }

    DDLogInfo(@"Added %d subs", [list count]);
    [[NSNotificationCenter defaultCenter] postNotificationName:SubscriptionsProcessedNotification object:list];
}

- (void)getServices {

}

@end