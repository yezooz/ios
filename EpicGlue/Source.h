//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "Service.h"

@class Counter;

@interface Source : Model

@property(readonly) NSNumber *sourceId;
@property(readonly) NSArray *subscriptions;
@property(readonly) NSString *name;
@property(readonly) NSString *description;
@property(readonly) NSString *icon;
@property(readonly) BOOL valueAllowed;
@property(readonly) NSString *valueHint;
@property(readonly) NSString *value;
@property(readonly) BOOL isLocked;

@property(atomic) Counter *counter;

+ (Source *) fromJSON:(NSDictionary *)json;

@end