//
// Created by Marek Mikuliszyn on 10/09/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <CocoaLumberjack/DDLogMacros.h>
#import "UserManager.h"
#import "Plan.h"
#import "User.h"
#import "Constants.h"
#import "Settings.h"
#import "CurrentSession.h"
#import "UserClient.h"
#import "RegisterByEmailRequest.h"
#import "LoginByEmailRequest.h"


@implementation UserManager {

@private
    User *_user;
    NSString *_token;
}

@synthesize user = _user;
@synthesize token = _token;

+ (UserManager *)instance {
    static UserManager *_instance = nil;

    @synchronized (self) {
        if (_instance == nil) {
            _instance = [[self alloc] init];

            [_instance setNotifications];

            if ([_instance isLoggedIn]) {
//                [[UserClient instance] me];
                [[NSNotificationCenter defaultCenter] postNotificationName:ENRefreshProfileRequest object:nil];
            }
        }
    }

    return _instance;
}

- (bool)isLoggedIn {
    return [[CurrentSession instance] currentUser] != nil;
}

- (void)logout {
    [[CurrentSession instance] setCurrentUser:nil];
}

- (BOOL)hasCompletedOnboarding {
    return [[CurrentSession instance] onboardingComplete];
}

- (void)onboardingComplete {
    return [[CurrentSession instance] setOnboardingComplete:YES];
}

- (void)setSelectedSourceId:(NSUInteger)sourceId service:(NSString *)service andSubscriptionId:(NSUInteger)subscriptionId {
    CurrentSession *session = [CurrentSession instance];
    [session setSelectedSourceId:sourceId];
    [session setSelectedServiceShortName:service];
    [session setSelectedSubscriptionId:subscriptionId];
}

- (User *)user {
    return [User fromJSON:[[CurrentSession instance] currentUser]];
}

- (NSString *)token {
    return [[CurrentSession instance] userToken];
}

- (void)setNotifications {
    [[NSNotificationCenter defaultCenter] addObserverForName:ENRefreshProfileRequest
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification) {
                                                      DDLogInfo(@"%@", ENRefreshProfileRequest);
                                                      [[UserClient instance] me];
                                                  }];

    [[NSNotificationCenter defaultCenter] addObserverForName:ENRegisterByEmailRequest
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification) {
                                                      DDLogInfo(@"%@", ENRegisterByEmailRequest);
                                                      if ([notification.object isKindOfClass:[RegisterByEmailRequest class]]) {
                                                          RegisterByEmailRequest *req = notification.object;
                                                          [[UserClient instance] registerViaEmail:req.email andPassword:req.password];
                                                      } else {
                                                          DDLogError(@"%@", @"Object is not RegisterByEmailRequest");
                                                      }
                                                  }];

    [[NSNotificationCenter defaultCenter] addObserverForName:ENLoginByEmailRequest
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification) {
                                                      NSLog(@"%@", ENLoginByEmailRequest);
                                                      if ([notification.object isKindOfClass:[LoginByEmailRequest class]]) {
                                                          LoginByEmailRequest *req = notification.object;
                                                          [[UserClient instance] loginViaEmail:req.email andPassword:req.password];
                                                      } else {
                                                          DDLogError(@"%@", @"Object is not LoginByEmailRequest");
                                                      }
                                                  }];
}

@end