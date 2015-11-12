//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "Model.h"

@class Source;
@class ServiceProfile;
@class Counter;


@interface Subscription : Model

@property(readonly) NSNumber *subscriptionId;
@property(readonly) NSString *icon;
@property(readonly) NSString *value;
@property(readonly) NSDate *lastRefreshAt;
@property(readonly) NSString *status;
@property(readonly) BOOL hasSubscribed;

@property(atomic) Counter *counter;

+ (Subscription *) fromJSON:(NSDictionary *)json;

@end