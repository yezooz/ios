//
// Created by Marek Mikuliszyn on 16/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "CurrentSession.h"
#import "State.h"
#import "CurrentSubscriptionState.h"
#import "CurrentServiceState.h"

NSString *const CurrentSessionKey = @"CurrentSessionKey";
NSString *const CurrentSubscriptionStateKey = @"CurrentSubscriptionStateKey";
NSString *const CurrentServiceStateKey = @"CurrentServiceState";
NSString *const PreviousFeedStateKey = @"PreviousFeedStateKey";

@implementation CurrentSession {

@private
    NSDictionary *_states;
}

@synthesize states = _states;

+ (CurrentSession *)instance {
    static CurrentSession *_instance = nil;

    @synchronized (self) {
        if (_instance == nil) {
            _instance = [[self alloc] init];
            [_instance restore];
        }
    }

    return _instance;
}

- (void)store {
    for (NSString *key in self.states) {
        id <State> state = [self.states objectForKey:key];
        [state store];
    }

    NSUserDefaults *def = [NSUserDefaults standardUserDefaults];
    [def setValue:[self.states allKeys] forKey:CurrentSessionKey];
}

- (void)restore {
    NSUserDefaults *def = [NSUserDefaults standardUserDefaults];

    if (self.states == nil) {
        self.states = [NSDictionary dictionary];
    }

    [self.states setValue:[[CurrentServiceState alloc] init] forKey:CurrentServiceStateKey];
    [self.states setValue:[[CurrentSubscriptionState alloc] init] forKey:CurrentSubscriptionStateKey];
//    [self.states setValue:[[PreviousFeedState alloc] init]; forKey:PreviousFeedStateKey];

//    for (NSString *key in self) {
//
//    }
}

@end