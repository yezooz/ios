//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>

@class ItemList;
@class DataSource;
@class Filter;
@class Connector;
@class URL;
@class FilterList;

@interface ItemListManager : NSObject

@property (nonatomic) Connector *conn;
@property (nonatomic) URL *url;
@property (nonatomic) FilterList *filterList;
@property (nonatomic) ItemList *currentItemList;
@property (nonatomic) DataSource *dataSource;
@property (nonatomic) BOOL inProgress;
@property (atomic) NSMutableSet *readItems;

+ (ItemListManager *)instance;

+ (ItemListManager *)initWithDataSource:(DataSource *)ds;

- (void)loadEarlier;

- (void)loadLater;

- (void)newDataSource:(DataSource *)data;

- (void)addReadItem:(NSString *)hash;

- (void)syncReadItems;

@end