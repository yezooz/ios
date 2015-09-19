//
// Created by Marek Mikuliszyn on 16/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <CocoaLumberjack/DDLogMacros.h>
#import "ItemClient.h"
#import "ItemList.h"
#import "APIError.h"
#import "Settings.h"
#import "JSONResponse.h"
#import "Analytics.h"
#import "Item.h"


@implementation ItemClient {

}

+ (ItemClient *)instance {
    static ItemClient *_instance = nil;

    @synchronized (self) {
        if (_instance == nil) {
            _instance = [[self alloc] init];
        }
    }

    return _instance;
}

- (void)getItems:(NSURL *)URL
       onSuccess:(void (^)(ItemList *items))success
       onFailure:(void (^)(APIError *error))failure
          notify:(id <Notification>)notification {
    [self GET:URL onSuccess:^(JSONResponse *json) {
        ItemList *items = [[ItemList alloc] init];
        [items setItems:[[json getResponse] objectForKey:@"data"]];

        if ([[URL absoluteString] rangeOfString:@"before:"].location != NSNotFound) {
            [[NSNotificationCenter defaultCenter] postNotificationName:NewerItemsAvailableNotification object:items];
        } else if ([[URL absoluteString] rangeOfString:@"after:"].location != NSNotFound) {
            [[NSNotificationCenter defaultCenter] postNotificationName:OlderItemsAvailableNotification object:items];
        } else {
            [[NSNotificationCenter defaultCenter] postNotificationName:NewItemsNotification object:items];
        }

        if (success != nil) {
            success(items);
        }
    } onFailure:^(APIError *error) {
        DDLogInfo(@"failed %@", error.localizedDescription);

        if (failure != nil) {
            failure(error);
        }

    } notify:notification];
}


@end