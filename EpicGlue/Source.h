//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "Service.h"

@interface Source : NSObject

@property(readonly) NSInteger *sourceId;
@property(readonly) NSString *serviceName;
@property(readonly) NSArray *subscriptions;
@property(readonly) NSString *name;
@property(readonly) NSString *description;
@property(readonly) NSString *icon;
@property(readonly) BOOL filterAllowed;
@property(readonly) NSString *filter;
@property(readonly) BOOL valueAllowed;
@property(readonly) NSString *value;

- (id)initWithJSON:(NSDictionary *)json;

+ (Source *)fromJSON:(NSDictionary *)json;

@end