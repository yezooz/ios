//
// Created by Marek Mikuliszyn on 16/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "APIClient.h"

@class ItemHashList;


@interface SyncItemClient : APIClient
+ (SyncItemClient *)instance;


- (void)sync:(ItemHashList *)items
   onSuccess:(void (^)())success
   onFailure:(void (^)(APIError *error))failure
      notify:(id <Notification>)notification;

@end