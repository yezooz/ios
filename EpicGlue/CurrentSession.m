//
// Created by Marek Mikuliszyn on 16/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "CurrentSession.h"
#import "Settings.h"

@implementation CurrentSession
{

@private
    NSDictionary *_currentUser;
    NSString *_userToken;
    BOOL _onboardingComplete;
    NSUInteger _selectedTopBarOption;
    NSUInteger _selectedSideBarOption;
    NSArray *_readItemIds;
    NSUInteger _selectedSourceId;
    NSString *_selectedServiceShortName;
    NSUInteger _selectedSubscriptionId;
    NSString *_currentUserJSON;
}

@synthesize userToken = _userToken;
@synthesize onboardingComplete = _onboardingComplete;
@synthesize selectedTopBarOption = _selectedTopBarOption;
@synthesize selectedSideBarOption = _selectedSideBarOption;
@synthesize readItemIds = _readItemIds;
@synthesize selectedSourceId = _selectedSourceId;
@synthesize selectedServiceShortName = _selectedServiceShortName;
@synthesize selectedSubscriptionId = _selectedSubscriptionId;

@synthesize currentUserJSON = _currentUserJSON;

+ (CurrentSession *) instance
{
    static CurrentSession *_instance = nil;

    @synchronized (self)
    {
        if (_instance == nil)
        {
            _instance = [[self alloc] init];

            NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];

            // TEMP!
//            if ([defaults objectForKey:EGUserToken] == nil) {
//                [defaults setObject:@"eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjN9.vadcNxZayE24VrIigrGFGSQR-QtznGnvRHjR2Kxkiv4" forKey:EGUserToken];
//                [defaults setObject:@"eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjR9.FEjOdKz5e5qcon-NwHhz1It5i3_jajvnRryWpoX1RTc" forKey:EGUserToken];
//            }

//            if ([defaults objectForKey:EGCurrentUser] == nil) {
//                [defaults setObject:@{
//                        @"id": @1,
//                        @"username": @"test",
//                        @"email": @"test@test.com",
//                        @"plan": @{
//                                @"name": @"Free",
//                                @"short_name": @"free",
//                                @"ttl": @0,
//                                @"ttl_description": @"24 hours",
//                                @"price": @0
//                        }
//                } forKey:EGCurrentUser];
//            }

            _instance.currentUser = [defaults objectForKey:EGCurrentUser];
            _instance.userToken = [defaults stringForKey:EGUserToken];

            if ([defaults integerForKey:EGSelectedSource] == (NSInteger) @0)
            {
                _instance.selectedSourceId = 0;
            } else
            {
                _instance.selectedSourceId = (NSUInteger) [defaults integerForKey:EGSelectedSource];
            }

            if ([defaults stringForKey:EGSelectedService] != nil)
            {
                _instance.selectedServiceShortName = [defaults stringForKey:EGSelectedService];
            }

            if ([defaults integerForKey:EGSelectedSubscription] == (NSInteger) @0)
            {
                _instance.selectedSubscriptionId = 0;
            } else
            {
                _instance.selectedSubscriptionId = (NSUInteger) [defaults integerForKey:EGSelectedSubscription];
            }

            if ([defaults integerForKey:EGSelectedTopBarOption] == (NSInteger) @0)
            {
                _instance.selectedTopBarOption = 0;
            } else
            {
                _instance.selectedTopBarOption = (NSUInteger) [defaults integerForKey:EGSelectedTopBarOption];
            }

            if ([defaults integerForKey:EGSelectedSideBarOption] == (NSInteger) @0)
            {
                _instance.selectedSideBarOption = 0;
            } else
            {
                _instance.selectedSideBarOption = (NSUInteger) [defaults integerForKey:EGSelectedSideBarOption];
            }

            _instance.onboardingComplete = [defaults boolForKey:EGOnboardingComplete];

            if ([defaults arrayForKey:EGReadItemIds] == nil)
            {
                _instance.readItemIds = [NSArray array];
            } else
            {
                _instance.readItemIds = [defaults arrayForKey:EGReadItemIds];
            }
        }
    }

    return _instance;
}

- (NSDictionary *) currentUser
{
    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    self.currentUserJSON = [defaults stringForKey:EGCurrentUser];

    if (self.currentUserJSON == nil)
    {
        return nil;
    }

    NSError *error = nil;
    NSData *data = [self.currentUserJSON dataUsingEncoding:NSUTF8StringEncoding];
    NSDictionary *jsonResponse = [NSJSONSerialization JSONObjectWithData:data
                                                                 options:(NSJSONReadingOptions) kNilOptions
                                                                   error:&error];

    return jsonResponse;
}

- (void) setCurrentUser:(NSDictionary *)currentUser
{
    NSError *error = nil;
    NSData *json;

    if ([NSJSONSerialization isValidJSONObject:currentUser])
    {
        json = [NSJSONSerialization dataWithJSONObject:currentUser options:NSJSONWritingPrettyPrinted error:&error];

        if (json != nil && error == nil)
        {
            self.currentUserJSON = [[NSString alloc] initWithData:json encoding:NSUTF8StringEncoding];

            NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
            [defaults setObject:self.currentUserJSON forKey:EGCurrentUser];
        }
    }
}

- (void) setUserToken:(NSString *)userToken
{
    _userToken = userToken;

    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    [defaults setObject:userToken forKey:EGUserToken];
}

- (void) setSelectedSourceId:(NSUInteger)selectedSourceId
{
    _selectedSourceId = selectedSourceId;

    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    [defaults setInteger:(NSInteger) selectedSourceId forKey:EGSelectedSource];
}

- (void) setSelectedServiceShortName:(NSString *)selectedServiceShortName
{
    _selectedServiceShortName = selectedServiceShortName;

    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    [defaults setObject:selectedServiceShortName forKey:EGSelectedService];
}

- (void) setSelectedSubscriptionId:(NSUInteger)selectedSubscriptionId
{
    _selectedSubscriptionId = selectedSubscriptionId;

    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    [defaults setInteger:(NSInteger) selectedSubscriptionId forKey:EGSelectedSubscription];
}

- (void) setSelectedTopBarOption:(NSUInteger)selectedTopBarOption
{
    _selectedTopBarOption = selectedTopBarOption;

    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    [defaults setInteger:selectedTopBarOption forKey:EGSelectedTopBarOption];
}

- (void) setSelectedSideBarOption:(NSUInteger)selectedSideBarOption
{
    _selectedSideBarOption = selectedSideBarOption;

    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    [defaults setInteger:selectedSideBarOption forKey:EGSelectedSideBarOption];
}

- (void) setReadItemIds:(NSArray *)readItemIds
{
    _readItemIds = readItemIds;

    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    [defaults setObject:readItemIds forKey:EGReadItemIds];
}

- (void) setOnboardingComplete:(BOOL)onboardingComplete
{
    _onboardingComplete = onboardingComplete;

    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    [defaults setBool:onboardingComplete forKey:EGOnboardingComplete];
}

@end