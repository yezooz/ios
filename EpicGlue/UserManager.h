//
// Created by Marek Mikuliszyn on 10/09/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>

@class User;

@interface UserManager : NSObject

+ (UserManager *) instance;

- (bool) isLoggedIn;

- (void) logout;

- (User *) user;

- (NSString *) token;

- (void) setNotifications;

- (BOOL) hasCompletedOnboarding;

- (void) onboardingComplete;

- (void) setSelectedSourceId:(NSUInteger)sourceId
                     service:(NSString *)service
           andSubscriptionId:(NSUInteger)subscriptionId;

@end