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

// Marek
const NSString *TOKEN = @"eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjN9.vadcNxZayE24VrIigrGFGSQR-QtznGnvRHjR2Kxkiv4";
// Faizan
//const NSString *TOKEN = @"eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjR9.FEjOdKz5e5qcon-NwHhz1It5i3_jajvnRryWpoX1RTc";

+ (UserManager *)instance {
    static UserManager *_instance = nil;

    @synchronized (self) {
        if (_instance == nil) {
            _instance = [[self alloc] init];
            _instance.user = nil;

            _instance.user = [User testUser];

            _instance.token = TOKEN;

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

                                                      self.token = (NSString *) TOKEN;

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

                                                      self.token = (NSString *) TOKEN;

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
    return YES;
}

- (void)onboardingComplete {

}


@end