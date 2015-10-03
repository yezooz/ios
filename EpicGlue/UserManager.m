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

            _instance.token = @"eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjN9.vadcNxZayE24VrIigrGFGSQR-QtznGnvRHjR2Kxkiv4";

            [_instance setNotifications];
        }
    }

    return _instance;
}

- (bool)isLoggedIn {
    return _user != nil;
}

- (void)setNotifications {

}

- (BOOL)hasCompletedOnboarding {
    return NO;
}

- (void)onboardingComplete {

}


@end