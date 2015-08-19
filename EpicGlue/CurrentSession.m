//
// Created by Marek Mikuliszyn on 16/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "CurrentSession.h"
#import "State.h"
#import "CurrentSubscriptionState.h"
#import "CurrentServiceState.h"
#import "Settings.h"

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
            _instance.states = @{
                    CurrentSubscriptionStateKey: [CurrentSubscriptionState stateWithKey:CurrentSubscriptionStateKey],
                    CurrentServiceStateKey:      [CurrentServiceState stateWithKey:CurrentServiceStateKey],
            };
        }
    }

    return _instance;
}

- (CurrentSubscriptionState *)getSubscriptionState {
    return [self.states objectForKey:CurrentSubscriptionStateKey];
}

- (CurrentServiceState *)getServiceState {
    return [self.states objectForKey:CurrentServiceStateKey];
}

@end