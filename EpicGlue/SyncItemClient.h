// Sync read items
//
// Created by Marek Mikuliszyn on 16/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "APIClient.h"
#import "SyncableItemList.h"

@class ItemHashList;


@interface SyncItemClient : APIClient <SyncableItemList>

+ (SyncItemClient *)instance;

@end