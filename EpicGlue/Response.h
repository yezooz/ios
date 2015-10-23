//
// Created by Marek Mikuliszyn on 16/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>

@protocol Response <NSObject>

- (BOOL)isError;
- (APIError *)getError;

@optional
- (NSDictionary *)getObject;

- (NSArray *)getArray;
@end