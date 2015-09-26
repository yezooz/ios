//
// Created by Marek Mikuliszyn on 26/09/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>


@interface Counter : NSObject

@property (atomic) NSNumber *value;

- (instancetype)initWithValue:(NSNumber *)value;

+ (instancetype)counterWithValue:(NSNumber *)value;

- (NSNumber *)get;

- (void)set:(NSNumber *)v;

@end