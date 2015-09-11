//
// Created by Marek Mikuliszyn on 10/09/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>


@interface Video : NSObject

@property (readonly) NSString *sizeName;
@property (readonly) NSString *URL;
@property (readonly) NSNumber *width;
@property (readonly) NSNumber *height;

- (id)initWithJSON:(NSDictionary *)json;

+ (Video *)fromJSON:(NSDictionary *)j;

@end