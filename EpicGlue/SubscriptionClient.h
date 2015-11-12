// Get subscriptions. In future also take care of sub/unsub actions.
//
// Created by Marek Mikuliszyn on 29/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "APIClient.h"

@class SubscriptionList;
@class Counter;
@class Source;
@class ServiceProfile;


@interface SubscriptionClient : APIClient

+ (SubscriptionClient *) instance;

- (void) getLists;

- (void) getCounters;

- (void) subscribeTo:(NSNumber *)source;

- (void) subscribeTo:(NSNumber *)source withValue:(NSString *)value;

- (void) subscribeTo:(NSNumber *)source withValue:(NSString *)value andProfile:(NSNumber *)profile;

- (void) unsubscribe:(NSUInteger)userSubId;

@end