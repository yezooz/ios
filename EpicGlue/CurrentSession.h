// Allows to interact with session
//
// Created by Marek Mikuliszyn on 16/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>

@class CurrentSubscriptionState;
@class CurrentServiceState;

@interface CurrentSession : NSObject

@property(nonatomic) NSDictionary *states;

+ (CurrentSession *)instance;

- (CurrentSubscriptionState *)getSubscriptionState;

- (CurrentServiceState *)getServiceState;

@end