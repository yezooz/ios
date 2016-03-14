//
// Created by Marek Mikuliszyn on 14/03/16.
// Copyright (c) 2016 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>

@class UITableViewHeaderFooterView;


@interface SpecialViews : NSObject
- (void)addHeader:(UITableViewHeaderFooterView *)header;

- (void)addFooter:(UITableViewHeaderFooterView *)footer;

- (NSInteger)count;

- (NSInteger)countHeaders;

- (NSInteger)countFooters;
@end