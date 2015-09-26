// Get subscriptions. In future also take care of sub/unsub actions.
//
// Created by Marek Mikuliszyn on 29/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "APIClient.h"

@class SubscriptionList;
@class Counter;


@interface SubscriptionClient : APIClient

@property (atomic) Counter *counter;

+ (SubscriptionClient *)instance;

- (void)getLists;

- (void)getCounters;

@end