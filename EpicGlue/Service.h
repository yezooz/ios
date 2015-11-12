//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "ServiceCategory.h"
#import "Model.h"

@class SubscriptionList;
@class Counter;

@interface Service : Model

@property(readonly) NSNumber *serviceId;
@property(readonly) ServiceCategory *category;
@property(readonly) NSArray *sources;
@property(readonly) NSString *shortName;
@property(readonly) NSString *name;
@property(readonly) NSString *description;
@property(readonly) NSString *icon;
@property(readonly) BOOL isLocked;
@property(readonly) NSString *unlockURL;

@property(atomic) Counter *counter;

+ (Service *) fromJSON:(NSDictionary *)json;

@end