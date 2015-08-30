// Manage items
//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>

@class ItemList;
@class URL;
@class ItemHashList;

@interface ItemListManager : NSObject

@property(nonatomic) URL *url;
@property(nonatomic) ItemList *currentItemList;
@property(nonatomic) BOOL inProgress;
@property(atomic) ItemHashList *readItems;

+ (ItemListManager *)instance;

- (void)loadAll;

- (void)loadEarlier;

- (void)loadLater;

- (void)addReadItem:(NSString *)hash;

- (void)syncReadItems;

@end