// Manage items
//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>

@class ItemList;
@class URL;
@class ItemHashList;
@class DataSource;
@protocol Notification;

@interface ItemListManager : NSObject

@property(nonatomic) DataSource *dataSource;
@property(nonatomic) URL *url;
@property(atomic) ItemList *currentItemList;
@property(atomic) ItemHashList *readItems;

+ (ItemListManager *)instance;

- (void)load;
- (void)loadWithNotification:(id<Notification>)notification;

- (void)loadEarlier;

- (void)loadLater;

- (void)addReadItem:(NSString *)hash;

- (void)syncReadItems;

@end