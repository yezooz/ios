//
// Created by Marek Mikuliszyn on 10/09/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>

@class SubscriptionList;


@interface SubscriptionManager : NSObject

@property (atomic) SubscriptionList *everythingList;
@property (atomic) SubscriptionList *usersList;

+ (SubscriptionManager *)instance;

- (void)setNotifications;

- (void)fetch;

- (SubscriptionList *)getAll;

- (SubscriptionList *)getUsers;

@end