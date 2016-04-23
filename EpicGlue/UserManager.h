//
// Created by Marek Mikuliszyn on 10/09/15.
// Copyright (c) 2015-16 OnlyEpicApps. All rights reserved.
//

#import <Foundation/Foundation.h>

@class User;
@class Plan;

@interface UserManager : NSObject

+ (instancetype)instance;

- (bool)isLoggedIn;

- (void)logout;

- (User *)user;

- (NSString *)token;

- (void)setNotifications;

- (BOOL)hasCompletedOnboarding;

- (void)onboardingComplete;

- (NSArray *)getPlans;

- (void)payForPlan:(Plan *)plan;

- (void)paidForPlan:(Plan *)plan withReceipt:(NSString *)receipt;

- (void)failedToPayForPlan:(Plan *)plan;

- (void)setSelectedSourceId:(NSInteger)sourceId
                    service:(NSString *)service
          andSubscriptionId:(NSInteger)subscriptionId;

@end