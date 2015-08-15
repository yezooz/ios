//
// Created by Marek Mikuliszyn on 02/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>


@interface ServiceCategory : NSObject

@property (nonatomic) NSString *name;

+ (ServiceCategory *)fromJSON:(NSDictionary *)json;

@end