//
// Created by Marek Mikuliszyn on 16/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "CurrentSubscriptionState.h"
#import "Settings.h"

static NSString *SubscriptionIdKey = @"subscriptionId";

@implementation CurrentSubscriptionState {

}

- (NSString *)getSubscriptionId {
    return [self getForKey:SubscriptionIdKey];
}

- (void)setSubscriptionId:(NSString *)subscriptionId {
    [self setObject:subscriptionId forKey:@"subscriptionId"];
}

@end