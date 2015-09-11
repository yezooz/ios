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
   onSuccess:(void (^)())success
   onFailure:(void (^)(APIError *error))failure
      notify:(id <Notification>)notification
{
    Payload *payload = [Payload instanceWith:@{@"items" : [[items getList] componentsJoinedByString:@","]}];

    [self POST:[self buildURLWith:@"/items/read"] withPayload:payload onSuccess:success onFailure:failure notify:notification];
}


@end