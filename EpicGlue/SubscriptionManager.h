//
// Created by Marek Mikuliszyn on 10/09/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>

@class SubscriptionList;
@class Counter;
@class JSONResponse;


@interface SubscriptionManager : NSObject

@property(atomic) SubscriptionList *everythingList;
@property(atomic) SubscriptionList *usersList;

@property(atomic) Counter *counter;

+ (SubscriptionManager *) instance;

- (void) setNotifications;

- (void) fetch;

- (void) parseSubscriptions:(JSONResponse *)json;

- (void) fetchCounters;

- (void) parseCounters:(NSDictionary *)json;

@end