//
// Created by Marek Mikuliszyn on 10/09/15.
// Copyright (c) 2015-16 OnlyEpicApps. All rights reserved.
//

#import <Foundation/Foundation.h>

@class User;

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

- (void)payForPlan:(NSUInteger)key;

- (void)setSelectedSourceId:(NSInteger)sourceId
                    service:(NSString *)service
          andSubscriptionId:(NSInteger)subscriptionId;

@end