// Manage items
//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>

@class ItemList;
@class ItemHashList;
@class DataSource;
@protocol Notification;
@class Subscription;
@class Service;

@interface ItemListManager : NSObject

@property(atomic) DataSource *dataSource;
@property(atomic) ItemList *currentItemList;
// Items not synced yet
@property(atomic) ItemHashList *readItems;
// All read items in current view, used to prevent backend propagation errors

+ (ItemListManager *)instance;

- (void)load;

- (void)loadWithNotification:(id<Notification>)notification;

- (void)loadEarlier;

- (void)loadLater;

- (void)readAll;

- (void)addReadItem:(NSString *)hash;

- (void)syncReadItems;

- (void)setNewDataSource;

- (void)setNewDataSourceWithSubscription:(Subscription *)subscription;

- (void)setNewDataSourceWithService:(Service *)service;

@end