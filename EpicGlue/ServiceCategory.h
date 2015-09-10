//
// Created by Marek Mikuliszyn on 02/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>


@interface ServiceCategory : NSObject

@property(readonly) NSInteger *categoryId;
@property(readonly) NSString *name;
@property(readonly) NSString *icon;

- (id)initWithJSON:(NSDictionary *)json;

+ (ServiceCategory *)fromJSON:(NSDictionary *)json;

@end