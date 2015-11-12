//
// Created by Marek Mikuliszyn on 02/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "Model.h"


@interface ServiceCategory : Model

@property(readonly) NSNumber *categoryId;
@property(readonly) NSString *name;
@property(readonly) NSString *icon;

+ (ServiceCategory *) fromJSON:(NSDictionary *)json;

@end