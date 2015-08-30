// Manage and sync pinned items
//
// Created by Marek Mikuliszyn on 30/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "SyncableItemList.h"

@protocol Notification;
@class APIError;
@class ItemHashList;


@interface PinItemClient : NSObject<SyncableItemList>

+ (PinItemClient *)instance;

@end