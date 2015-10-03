//
// Created by Marek Mikuliszyn on 10/09/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>

@class User;
@class Service;
@class Source;
@class Subscription;

@interface UserManager : NSObject

@property(nonatomic) User *user;
@property(nonatomic) NSString *token;

@property(nonatomic) Service *selectedService;
@property(nonatomic) Source *selectedSource;
@property(nonatomic) Subscription *selectedSubscription;

+ (UserManager *)instance;

- (bool)isLoggedIn;
- (void)logout;

- (void)setNotifications;

- (BOOL)hasCompletedOnboarding;

- (void)onboardingComplete;

- (void)parseMe:(NSDictionary *)json;
- (void)parseLoginResponse:(NSDictionary *)json;
- (void)parseRegisterResponse:(NSDictionary *)json;

@end