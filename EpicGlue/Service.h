//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "ServiceCategory.h"

@interface Service : NSObject

@property(readonly) NSString *serviceId;
@property(readonly) ServiceCategory *category;
@property(readonly) NSString *shortName;
@property(readonly) NSString *description;

- (id)initWithJSON:(NSDictionary *)json;

+ (Service *)fromJSON:(NSDictionary *)json;

@end