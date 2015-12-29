//
// Created by Marek Mikuliszyn on 29/12/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>

typedef enum
{
    FilterValueTypeString = 0,
    FilterValueTypeInteger = 1,
    FilterValueTypeBool = 2
} FilterValueType;

@interface Filter : NSObject

@property(readonly) FilterValueType valueType;
@property(nonatomic) NSString *key;
@property(nonatomic) NSMutableArray *values;

- (id) getValue;

- (void) setValues:(id)values;

- (void) setValue:(id)value;

@end