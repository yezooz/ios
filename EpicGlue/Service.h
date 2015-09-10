//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "ServiceCategory.h"

@class SubscriptionList;

@interface Service : NSObject

@property(readonly) NSInteger *serviceId;
@property(readonly) ServiceCategory *category;
@property(readonly) NSArray *sources;
@property(readonly) NSString *shortName;
@property(readonly) NSString *name;
@property(readonly) NSString *description;
@property(readonly) NSString *icon;

- (id)initWithJSON:(NSDictionary *)json;

+ (Service *)fromJSON:(NSDictionary *)json;

@end