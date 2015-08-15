//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "ServiceCategory.h"

@interface Service : NSObject

@property(nonatomic) NSString *serviceId;
@property(nonatomic) ServiceCategory *category;
@property(nonatomic) NSString *shortName;
@property(nonatomic) NSString *description;

+ (Service *)fromJSON:(NSDictionary *)json;

@end