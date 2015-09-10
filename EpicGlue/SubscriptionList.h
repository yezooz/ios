//
// Created by Marek Mikuliszyn on 10/09/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>

@class Service;


@interface SubscriptionList : NSObject

@property (atomic) NSMutableArray *list;

- (instancetype)initWithList:(NSMutableArray *)list;

+ (instancetype)listWithList:(NSMutableArray *)list;


- (Service *)serviceAtIndex:(NSInteger *)index;

- (void)addService:(Service *)service;

- (NSInteger *)count;

@end