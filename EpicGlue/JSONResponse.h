//
// Created by Marek Mikuliszyn on 19/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "Response.h"


@interface JSONResponse : NSObject <Response>

@property(nonatomic, readonly) NSArray *array;
@property(nonatomic, readonly) NSDictionary *dict;

+ (JSONResponse *)fromJSON:(NSDictionary *)json;

- (JSONResponse *)initWithArray:(NSArray *)array;

- (JSONResponse *)initWithDict:(NSDictionary *)dict;

@end