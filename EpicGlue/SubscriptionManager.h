//
// Created by Marek Mikuliszyn on 10/09/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>

@class SubscriptionList;
@class Counter;


@interface SubscriptionManager : NSObject

@property (atomic) SubscriptionList *everythingList;
@property (atomic) SubscriptionList *usersList;

@property (atomic) Counter *counter;

+ (SubscriptionManager *)instance;

- (void)fetch;
- (void)parseSubscriptions:(NSDictionary *)json;

- (void)setNotifications;

- (void)fetchCounters;
- (void)parseCounters:(NSDictionary *)json;

@end