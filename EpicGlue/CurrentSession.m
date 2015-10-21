//
// Created by Marek Mikuliszyn on 16/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "CurrentSession.h"
#import "Settings.h"

@implementation CurrentSession {

@private
    NSDictionary *_currentUser;
    NSString *_userToken;
    BOOL _onboardingComplete;
    NSUInteger _selectedTopBarOption;
    NSUInteger _selectedSideBarOption;
    NSArray *_readItemIds;
    NSUInteger _selectedSourceId;
    NSUInteger _selectedServiceId;
    NSUInteger _selectedSubscriptionId;
}

@synthesize currentUser = _currentUser;
@synthesize userToken = _userToken;
@synthesize onboardingComplete = _onboardingComplete;
@synthesize selectedTopBarOption = _selectedTopBarOption;
@synthesize selectedSideBarOption = _selectedSideBarOption;
@synthesize readItemIds = _readItemIds;
@synthesize selectedSourceId = _selectedSourceId;
@synthesize selectedServiceId = _selectedServiceId;
@synthesize selectedSubscriptionId = _selectedSubscriptionId;

+ (CurrentSession *)instance {
    static CurrentSession *_instance = nil;

    @synchronized (self) {
        if (_instance == nil) {
            _instance = [[self alloc] init];

            NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];

            // TEMP!
            if ([defaults objectForKey:EGUserToken] == nil) {
                [defaults setObject:@"eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjN9.vadcNxZayE24VrIigrGFGSQR-QtznGnvRHjR2Kxkiv4" forKey:EGUserToken];
//                [defaults setObject:@"eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjR9.FEjOdKz5e5qcon-NwHhz1It5i3_jajvnRryWpoX1RTc" forKey:EGUserToken];
            }
            if ([defaults objectForKey:EGCurrentUser] == nil) {
                [defaults setObject:@{
                        @"id": @1,
                        @"username": @"test",
                        @"email": @"test@test.com",
                        @"plan": @{
                                @"name": @"Free",
                                @"short_name": @"free",
                                @"ttl": @0,
                                @"ttl_description": @"24 hours",
                                @"price": @0
                        }
                } forKey:EGCurrentUser];
            }

            _instance.currentUser = [defaults objectForKey:EGCurrentUser];
            _instance.userToken = [defaults stringForKey:EGUserToken];

            if ([defaults integerForKey:EGSelectedSource] == (NSInteger) @0) {
                _instance.selectedSourceId = 0;
            } else {
                _instance.selectedSourceId = (NSUInteger) [defaults integerForKey:EGSelectedSource];
            }

            if ([defaults integerForKey:EGSelectedService] == (NSInteger) @0) {
                _instance.selectedService = 0;
            } else {
                _instance.selectedServiceId = (NSUInteger) [defaults integerForKey:EGSelectedService];
            }

            if ([defaults integerForKey:EGSelectedSubscription] == (NSInteger) @0) {
                _instance.selectedSubscription = 0;
            } else {
                _instance.selectedSubscriptionId = (NSUInteger) [defaults integerForKey:EGSelectedSubscription];
            }

            if ([defaults integerForKey:EGSelectedTopBarOption] == (NSInteger) @0) {
                _instance.selectedTopBarOption = 0;
            } else {
                _instance.selectedTopBarOption = (NSUInteger) [defaults integerForKey:EGSelectedTopBarOption];
            }

            if ([defaults integerForKey:EGSelectedSideBarOption] == (NSInteger) @0) {
                _instance.selectedSideBarOption = 0;
            } else {
                _instance.selectedSideBarOption = (NSUInteger) [defaults integerForKey:EGSelectedSideBarOption];
            }

            if ([defaults boolForKey:EGOnboardingComplete] == NO) {
                _instance.onboardingComplete = NO;
            } else {
                _instance.onboardingComplete = [defaults boolForKey:EGOnboardingComplete];
            }

            if ([defaults arrayForKey:EGReadItemIds] == nil) {
                _instance.readItemIds = [NSArray array];
            } else {
                _instance.readItemIds = [defaults arrayForKey:EGReadItemIds];
            }
        }
    }

    return _instance;
}

- (void)setCurrentUser:(NSDictionary *)currentUser {
    _currentUser = currentUser;

    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    [defaults setObject:currentUser forKey:EGCurrentUser];
}

- (void)setUserToken:(NSString *)userToken {
    _userToken = userToken;

    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    [defaults setObject:userToken forKey:EGUserToken];
}

- (void)setSelectedSource:(NSUInteger)selectedSourceId {
    _selectedSourceId = selectedSourceId;

    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    [defaults setInteger:(NSInteger) selectedSourceId forKey:EGSelectedSource];
}

- (void)setSelectedService:(NSUInteger)selectedServiceId {
    _selectedServiceId = selectedServiceId;

    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    [defaults setInteger:(NSInteger) selectedServiceId forKey:EGSelectedService];
}

- (void)setSelectedSubscription:(NSUInteger)selectedSubscriptionId {
    _selectedSubscriptionId = selectedSubscriptionId;

    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    [defaults setInteger:(NSInteger) selectedSubscriptionId forKey:EGSelectedSubscription];
}

- (void)setSelectedTopBarOption:(NSUInteger)selectedTopBarOption {
    _selectedTopBarOption = selectedTopBarOption;

    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    [defaults setInteger:selectedTopBarOption forKey:EGSelectedTopBarOption];
}

- (void)setSelectedSideBarOption:(NSUInteger)selectedSideBarOption {
    _selectedSideBarOption = selectedSideBarOption;

    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    [defaults setInteger:selectedSideBarOption forKey:EGSelectedSideBarOption];
}

- (void)setReadItemIds:(NSArray *)readItemIds {
    _readItemIds = readItemIds;

    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    [defaults setObject:readItemIds forKey:EGReadItemIds];
}

- (void)setOnboardingComplete:(BOOL)onboardingComplete {
    _onboardingComplete = onboardingComplete;

    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    [defaults setBool:onboardingComplete forKey:EGOnboardingComplete];
}

@end