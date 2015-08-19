// Holds hash list
//
// Created by Marek Mikuliszyn on 16/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>


@interface ItemHashList : NSObject

@property(nonatomic) NSMutableArray *array;

- (void)addHash:(NSString *)hash;

- (void)addHashList:(NSArray *)list;

- (NSArray *)getList;

@end