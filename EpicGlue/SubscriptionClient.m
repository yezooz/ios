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
    return [self getURLWithSuffix:@"subscriptions"];
}

- (void)getLists {
    [self GET:[self getURL] onSuccess:^(JSONResponse *json) {
        SubscriptionList *all = [[SubscriptionList alloc] init];
        SubscriptionList *subscriptions = [[SubscriptionList alloc] init];

        for (NSDictionary *dict in [json.dict objectForKey:@"data"]) {
            Service *service = [Service fromJSON:dict];
            BOOL isEmpty = NO;

            DDLogInfo(@"Service: %@", service.shortName);

            for (Source *source in [service sources]) {
//                DDLogInfo(@"Source: %@", source.name);

                if ([source.subscriptions count] == 0) {
                    isEmpty = YES;
                }
            }

            if (!isEmpty) {
                [subscriptions addService:service];
            }
            [all addService:service];
        }

        [[NSNotificationCenter defaultCenter] postNotificationName:SubscriptionsDownloadedNotification object:subscriptions];
        [[NSNotificationCenter defaultCenter] postNotificationName:ServicesDownloadedNotification object:all];
    } onFailure:^(APIError *error) {
        DDLogInfo(@"failed %@", error.localizedDescription);
    } notify:nil];
}

@end