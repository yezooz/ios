//
// Created by Marek Mikuliszyn on 02/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>


@interface ServiceCategory : NSObject

@property(readonly) NSString *categoryId;
@property(readonly) NSString *name;

- (id)initWithJSON:(NSDictionary *)json;

+ (ServiceCategory *)fromJSON:(NSDictionary *)json;

@end