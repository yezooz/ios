// Manage items
//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "Constants.h"

@class ItemList;
@class ItemHashList;
@class DataSource;
@protocol Notification;
@class Subscription;
@class Service;
@class Item;

@interface ItemManager : NSObject

@property(atomic) DataSource *dataSource;
@property(nonatomic) ItemList *currentItemList;
// Items not synced yet
@property(atomic) ItemHashList *readItems;
// All read items in current view, used to prevent backend propagation errors
@property(atomic) ItemHashList *currentReadItemList;

@property(nonatomic) SelectedTab selectedTab;

+ (ItemManager *) instance;

- (void) setNotifications;

- (void) load;

- (void) loadWithNotification:(id <Notification>)notification;

- (void) loadEarlier;

- (void) loadLater;

- (void) readAll;

- (void) pinItem:(Item *)item;

- (void) unpinItem:(Item *)item;

- (void) addReadItem:(Item *)item;

- (void) syncReadItems;

- (void) setNewDataSource;

- (void) setNewDataSourceWithSubscription:(Subscription *)subscription;

- (void) setNewDataSourceWithService:(Service *)service;

@end