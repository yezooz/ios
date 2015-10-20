//
// Created by Marek Mikuliszyn on 16/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "CurrentSession.h"
#import "Settings.h"
#import "User.h"

@implementation CurrentSession {

@private
    User *_currentUser;
    NSString *_userToken;
    NSUInteger _selectedServiceId;
    NSUInteger _selectedSubscriptionId;
    BOOL _onboardingComplete;
    NSUInteger _selectedTopBarOption;
    NSUInteger _selectedSideBarOption;
    NSArray *_readItemIds;
}

@synthesize currentUser = _currentUser;
@synthesize userToken = _userToken;
@synthesize selectedServiceId = _selectedServiceId;
@synthesize selectedSubscriptionId = _selectedSubscriptionId;
@synthesize onboardingComplete = _onboardingComplete;
@synthesize selectedTopBarOption = _selectedTopBarOption;
@synthesize selectedSideBarOption = _selectedSideBarOption;
@synthesize readItemIds = _readItemIds;

+ (CurrentSession *)instance {
    static CurrentSession *_instance = nil;

    @synchronized (self) {
        if (_instance == nil) {
            _instance = [[self alloc] init];

            NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];

            _instance.currentUser = [defaults objectForKey:EGCurrentUser];
            _instance.userToken = [defaults stringForKey:EGUserToken];

            if ([defaults integerForKey:EGSelectedServiceId] == nil) {
                _instance.selectedServiceId = 0;
            } else {
                _instance.selectedServiceId = (NSUInteger) [defaults integerForKey:EGSelectedServiceId];
            }

            if ([defaults integerForKey:EGSelectedSubscriptionId] == nil) {
                _instance.selectedSubscriptionId = 0;
            } else {
                _instance.selectedSubscriptionId = (NSUInteger) [defaults integerForKey:EGSelectedSubscriptionId];
            }

            if ([defaults boolForKey:EGOnboardingComplete] == nil) {
                _instance.onboardingComplete = NO;
            } else {
                _instance.onboardingComplete = [defaults boolForKey:EGOnboardingComplete];
            }

            // ... itd; default values

            _instance.selectedTopBarOption = (NSUInteger) [defaults integerForKey:EGSelectedTopBarOption];
            _instance.selectedSideBarOption = (NSUInteger) [defaults integerForKey:EGSelectedSideBarOption];
            _instance.readItemIds = [defaults arrayForKey:EGReadItemIds];

            // Tokens
            // Marek
//            const NSString *TOKEN = @"eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjN9.vadcNxZayE24VrIigrGFGSQR-QtznGnvRHjR2Kxkiv4";
            // Faizan
//            const NSString *TOKEN = @"eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjR9.FEjOdKz5e5qcon-NwHhz1It5i3_jajvnRryWpoX1RTc";
        }
    }

    return _instance;
}

- (void)setCurrentUser:(User *)currentUser {
    _currentUser = currentUser;

    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    [defaults setObject:currentUser forKey:EGCurrentUser];
}

- (void)setUserToken:(NSString *)userToken {
    _userToken = userToken;

    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    [defaults setObject:userToken forKey:EGUserToken];
}

// ... itd; setters

@end