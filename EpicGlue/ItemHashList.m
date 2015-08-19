//
// Created by Marek Mikuliszyn on 16/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "ItemHashList.h"


@implementation ItemHashList {

@private
    NSMutableArray *_array;
}
@synthesize array = _array;

- (void)addHash:(NSString *)hash {
    [self.array addObject:hash];
}

- (void)addHashList:(NSArray *)list {
    [self.array addObjectsFromArray:list];
}

- (NSArray *)getList {
    return self.array;
}

@end