// Holds current user session
//
// Created by Marek Mikuliszyn on 16/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "Session.h"

FOUNDATION_EXPORT NSString *const CurrentSessionKey;
FOUNDATION_EXPORT NSString *const CurrentSubscriptionStateKey;
FOUNDATION_EXPORT NSString *const CurrentServiceStateKey;
FOUNDATION_EXPORT NSString *const PreviousFeedStateKey;

@interface CurrentSession : NSObject <Session>

@property(nonatomic) NSDictionary *states;

+ (CurrentSession *)instance;

@end