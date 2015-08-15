//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "Service.h"

@interface Source : NSObject

@property (nonatomic) NSString *sourceId;
@property(nonatomic) Service *service;
@property(nonatomic) NSString *name;
@property(nonatomic) NSString *description;
@property(nonatomic) BOOL allowFilter;
@property(nonatomic) BOOL allowValue;
@property(nonatomic) BOOL isPerUser;
@property(nonatomic) BOOL isActive;

+ (Source *)fromJSON:(NSDictionary *)json;

@end