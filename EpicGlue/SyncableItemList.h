//
// Created by Marek Mikuliszyn on 16/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>

@class APIError;
@class ItemHashList;

@protocol SyncableItemList <NSObject>
- (void) sync:(ItemHashList*)items
      success:(void (^)(id json))success
      failure:(void (^)(APIError *error))failure;
@end