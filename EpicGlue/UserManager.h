//
// Created by Marek Mikuliszyn on 10/09/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>

@class User;

@interface UserManager : NSObject

@property(nonatomic) User *user;
@property(nonatomic) NSString *token;

+ (UserManager *)instance;

- (bool)isLoggedIn;
- (void)logout;

- (void)setNotifications;

- (BOOL)hasCompletedOnboarding;

- (void)onboardingComplete;

- (void)parseMe:(NSDictionary *)json;
- (void)parseLoginResponse:(NSDictionary *)json;
- (void)parseRegisterResponse:(NSDictionary *)json;

- (void)setSelectedSourceId:(NSUInteger)sourceId
                  serviceId:(NSUInteger)serviceId
          andSubscriptionId:(NSUInteger)subscriptionId;

@end