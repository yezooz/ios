// Get subscriptions. In future also take care of sub/unsub actions.
//
// Created by Marek Mikuliszyn on 29/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "APIClient.h"

@class SubscriptionList;


@interface SubscriptionClient : APIClient
+ (SubscriptionClient *)instance;

- (void)getUserSubscriptions;
- (void)getServices;
- (NSURL *)getURL;

@end