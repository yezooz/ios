// Syncs list of read items (in ItemHashList) with /items/read endpoint
//
// Created by Marek Mikuliszyn on 16/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "SyncItemClient.h"
#import "ItemHashList.h"
#import "DDLegacyMacros.h"
#import "DDLog.h"
#import "Settings.h"
#import "Payload.h"
#import "DataSource.h"


@implementation SyncItemClient {

}

+ (SyncItemClient *)instance {
    static SyncItemClient *_instance = nil;

    @synchronized (self) {
        if (_instance == nil) {
            _instance = [[self alloc] init];
        }
    }

    return _instance;
}

- (void)sync:(ItemHashList *)items
     success:(void (^)(id json))success
     failure:(void (^)(APIError *error))failure
{
    [self sync:items onSuccess:success onFailure:failure notify:nil];
}

- (void)sync:(ItemHashList *)items
   onSuccess:(void (^)())success
   onFailure:(void (^)(APIError *error))failure
      notify:(id <Notification>)notification
{
    DataSource *ds = [[DataSource alloc] init];
    ds.itemIDs = [NSMutableArray arrayWithArray:[items getList]];

    [self POST:[NSURL URLWithString:[NSString stringWithFormat:@"%@/items/read?q=%@", ApiServer, [ds buildFilter]]] withPayload:nil onSuccess:success onFailure:failure notify:notification];
}

- (void)readAll:(DataSource *)ds
      onSuccess:(void (^)())success
      onFailure:(void (^)(APIError *error))failure
         notify:(id <Notification>)notification {
    [self POST:[NSURL URLWithString:[NSString stringWithFormat:@"%@/items/read?q=%@", ApiServer, [ds buildFilter]]] withPayload:nil onSuccess:success onFailure:failure notify:notification];
}

@end