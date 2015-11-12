// Holds hash list
//
// Created by Marek Mikuliszyn on 16/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>


@interface ItemHashList : NSObject

@property(nonatomic) NSMutableArray *array;

- (void) addHash:(NSString *)hash;

- (BOOL) hasHash:(NSString *)hash;

- (void) addHashList:(NSArray *)list;

- (void) removeHash:(NSString *)hash;

- (NSArray *) getList;

- (int) count;

@end