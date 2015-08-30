// Client responsible for fetching ItemList from the server, latest items, earlier and later.
//
// Created by Marek Mikuliszyn on 16/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "APIClient.h"

@class ItemList;
@class Item;

@interface ItemClient : APIClient

+ (ItemClient *)instance;

- (void)getAll:(void (^)(ItemList *items))success
     onFailure:(void (^)(APIError *error))failure
        notify:(id <Notification>)notification;

- (void)getNewerThan:(Item *)item
           onSuccess:(void (^)(ItemList *items))success
           onFailure:(void (^)(APIError *error))failure
              notify:(id<Notification>)notification;

- (void)getOlderThan:(Item *)item
           onSuccess:(void (^)(ItemList *items))success
           onFailure:(void (^)(APIError *error))failure
              notify:(id<Notification>)notification;

- (NSString *)getAllPath;

- (NSURL *)getURL;

@end