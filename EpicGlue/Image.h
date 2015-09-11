//
// Created by Marek Mikuliszyn on 10/09/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>


@interface Image : NSObject

@property (readonly) NSString *sizeName;
@property (readonly) NSString *URL;
@property (readonly) NSNumber *width;
@property (readonly) NSNumber *height;

- (id)initWithJSON:(NSDictionary *)json;

+ (Image *)fromJSON:(NSDictionary *)j;

@end