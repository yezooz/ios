//
// Created by Marek Mikuliszyn on 10/09/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "UserManager.h"
#import "Plan.h"
#import "User.h"
#import "Service.h"
#import "Source.h"
#import "Subscription.h"
#import "Constants.h"
#import "DDLogMacros.h"
#import "Settings.h"
#import "CurrentSession.h"
#import "UserClient.h"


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
                [[UserClient instance] me];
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

- (void)parseMe:(NSDictionary *)json {
    @try {
        User *user = [User fromJSON:json];
    }
    @catch (NSException *ex) {
        DDLogError(@"Incorrect User object received: %@", json);
        return;
    }

    DDLogDebug(@"%@", json);
    [[CurrentSession instance] setCurrentUser:json];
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
    [[NSNotificationCenter defaultCenter] addObserverForName:ENRegisterByEmailRequest
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification) {
                                                      DDLogInfo(@"%@", ENRegisterByEmailRequest);

                                                      NSInteger t = (NSInteger) [[NSDate date] timeIntervalSince1970];
                                                      if (t % 2 == 0) {
                                                          [[NSNotificationCenter defaultCenter] postNotificationName:ENRegisterByEmailSuccess object:nil];
                                                      } else {
                                                          [[NSNotificationCenter defaultCenter] postNotificationName:ENRegisterByEmailFailure object:@"Reason why register failed"];
                                                      }
                                                  }];

    [[NSNotificationCenter defaultCenter] addObserverForName:ENLoginByEmailRequest
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification) {
                                                      DDLogInfo(@"%@", ENLoginByEmailRequest);

                                                      NSInteger t = (NSInteger) [[NSDate date] timeIntervalSince1970];
                                                      if (t % 2 == 0) {
                                                          [[NSNotificationCenter defaultCenter] postNotificationName:ENLoginByEmailSuccess object:nil];
                                                      } else {
                                                          [[NSNotificationCenter defaultCenter] postNotificationName:ENLoginByEmailFailure object:@"Reason why register failed"];
                                                      }
                                                  }];
}

@end