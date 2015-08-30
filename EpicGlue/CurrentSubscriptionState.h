// Store and read from session current subscription
//
// Created by Marek Mikuliszyn on 16/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "State.h"


@interface CurrentSubscriptionState : State

- (NSString *)getSubscriptionId;

- (void)setSubscriptionId:(NSString *)subscriptionId;

@end