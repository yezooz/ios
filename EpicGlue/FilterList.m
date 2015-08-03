//
// Created by Marek Mikuliszyn on 23/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "FilterList.h"
#import "Filter.h"

@implementation FilterList {

@private
    NSArray *_list;
}
@synthesize list = _list;

+ (FilterList *)instance {
    static FilterList *_instance = nil;

    @synchronized (self) {
        if (_instance == nil) {
            _instance = [[self alloc] init];
            _instance.list = [NSArray array];
        }
    }

    return _instance;
}

+ (FilterList *)initWithFilters:(NSArray *)filters {
    FilterList *list = [[FilterList alloc] init];
    list.list = filters;

    return list;
}

- (NSArray *)getFilters {
    return [NSArray arrayWithArray:self.list];
}

- (void)addFilter:(Filter *)filter {
    NSMutableArray *newFilterList = [NSMutableArray arrayWithArray:self.list];
    [newFilterList addObject:filter];

    self.list = newFilterList;
}

- (void)purgeBeforeAfterFilters {
    NSMutableArray *newFilterList = [NSMutableArray array];

    for (Filter *f in self.list) {
        if ([f.key isEqualToString:@"before"] || [f.key isEqualToString:@"after"]) {
            continue;
        }

        [newFilterList addObject:f];
    }

    self.list = newFilterList;
}

- (BOOL)hasBeforeFilter {
    for (Filter *f in self.list) {
        if ([f.key isEqualToString:@"before"]) {
            return true;
        }
    }

    return false;
}

- (BOOL)hasAfterFilter {
    for (Filter *f in self.list) {
        if ([f.key isEqualToString:@"after"]) {
            return true;
        }
    }

    return false;
}

- (int)count {
    return [self.list count];
}


@end