//
// Created by Marek Mikuliszyn on 14/03/16.
// Copyright (c) 2016 Only Epic Apps. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "SpecialViews.h"

@interface SpecialViews ()
@property(nonatomic) NSArray *headers;
@property(nonatomic) NSArray *footers;
@end

@implementation SpecialViews

- (instancetype)init {
    self = [super init];
    if (self) {
        _headers = [NSArray array];
        _footers = [NSArray array];
    }

    return self;
}

- (void)addHeader:(UITableViewHeaderFooterView *)header {
    _headers = [_headers arrayByAddingObject:header];
}

- (void)addFooter:(UITableViewHeaderFooterView *)footer {
    _footers = [_footers arrayByAddingObject:footer];
}

- (NSInteger)count {
    return [self countHeaders] + [self countFooters];
}

- (NSInteger)countHeaders {
    return [_headers count];
}

- (NSInteger)countFooters {
    return [_footers count];
}


@end