//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>

@class Service;
@class User;


@interface ServiceProfile : NSObject

@property(nonatomic) User *user;
@property(nonatomic) Service *service;
@property(nonatomic) NSString *identifier;
@property(nonatomic) NSString *friendlyName;

+ (ServiceProfile *)fromJSON:(NSDictionary *)json;

@end