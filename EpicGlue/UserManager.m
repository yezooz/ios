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


@implementation UserManager {

@private
    User *_user;
    NSString *_token;
    Service *_selectedService;
    Source *_selectedSource;
    Subscription *_selectedSubscription;
}

@synthesize user = _user;

@synthesize token = _token;

@synthesize selectedService = _selectedService;
@synthesize selectedSource = _selectedSource;
@synthesize selectedSubscription = _selectedSubscription;

+ (UserManager *)instance {
    static UserManager *_instance = nil;

    @synchronized (self) {
        if (_instance == nil) {
            _instance = [[self alloc] init];
            _instance.user = nil;

            _instance.user = [User testUser];

            _instance.token = [[CurrentSession instance] userToken];

            [_instance setNotifications];
        }
    }

    return _instance;
}

- (bool)isLoggedIn {
//    return _user != nil;
    return _token != nil;
}

- (void)logout {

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

- (BOOL)hasCompletedOnboarding
{
    return [[CurrentSession instance] onboardingComplete];
}

- (void)onboardingComplete {
    return [[CurrentSession instance] setOnboardingComplete:YES];
}


@end