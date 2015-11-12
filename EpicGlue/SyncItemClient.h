// Sync read items
//
// Created by Marek Mikuliszyn on 16/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "APIClient.h"
#import "SyncableItemList.h"
#import "Item.h"

@class ItemHashList;
@class DataSource;


@interface SyncItemClient : APIClient <SyncableItemList>

+ (SyncItemClient *) instance;

- (NSURL *) getURLWithDS:(DataSource *)ds;

- (void) readAll:(DataSource *)ds
       onSuccess:(void (^)(JSONResponse *json))success
       onFailure:(void (^)(APIError *error))failure
          notify:(id <Notification>)notification;

- (void) pinItem:(Item *)item
       onSuccess:(void (^)(JSONResponse *json))success
       onFailure:(void (^)(APIError *error))failure
          notify:(id <Notification>)notification;

- (void) unpinItem:(Item *)item
         onSuccess:(void (^)(JSONResponse *json))success
         onFailure:(void (^)(APIError *error))failure
            notify:(id <Notification>)notification;

@end