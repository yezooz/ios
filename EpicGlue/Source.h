//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "Service.h"

@interface Source : NSObject

@property(readonly) NSString *sourceId;
@property(readonly) Service *service;
@property(readonly) NSString *name;
@property(readonly) NSString *description;
@property(readonly) NSString *filter;
@property(readonly) NSString *filterFieldName;
@property(readonly) NSString *value;
@property(readonly) NSString *valueFieldName;
@property(readonly) BOOL isPerUser;
@property(readonly) BOOL isActive;
@property(readonly) BOOL isPublic;

- (id)initWithJSON:(NSDictionary *)json;

+ (Source *)fromJSON:(NSDictionary *)json;

@end