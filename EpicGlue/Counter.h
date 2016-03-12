//
// Created by Marek Mikuliszyn on 26/09/15.
// Copyright (c) 2015-16 OnlyEpicApps. All rights reserved.
//

#import <Foundation/Foundation.h>


@interface Counter : NSObject

// TODO: NSInteger
@property(atomic) NSNumber *value;

- (instancetype)initWithValue:(NSNumber *)value;

+ (instancetype)counterWithValue:(NSNumber *)value;

@end