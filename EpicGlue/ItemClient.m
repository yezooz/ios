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


@implementation ItemClient
{

}

+ (ItemClient *) instance
{
    static ItemClient *_instance = nil;

    @synchronized (self)
    {
        if (_instance == nil)
        {
            _instance = [[self alloc] init];
        }
    }

    return _instance;
}

- (void) getItems:(NSString *)query
        onSuccess:(void (^)(ItemList *items))success
        onFailure:(void (^)(APIError *error))failure
           notify:(id <Notification>)notification
{
    [self   GET:[self getURLWithSuffix:[NSString stringWithFormat:@"items?q=%@", query]] onSuccess:^(JSONResponse *json)
    {
        ItemList *items = [[ItemList alloc] init];
        [items setItems:json.array];
        NSLog(@"%@",json.array);

        if ([query rangeOfString:@"before:"].location != NSNotFound)
        {
            [[NSNotificationCenter defaultCenter] postNotificationName:NewerItemsAvailableNotification object:items];
            [Analytics event:EVGetNewerItems];
        }
        else if ([query rangeOfString:@"after:"].location != NSNotFound)
        {
            [[NSNotificationCenter defaultCenter] postNotificationName:OlderItemsAvailableNotification object:items];
            [Analytics event:EVGetOlderItems];
        }
        else
        {
            [[NSNotificationCenter defaultCenter] postNotificationName:NewItemsNotification object:items];
            [Analytics event:EVGetItems];
        }

        if (success != nil)
        {
            success(items);
        }
    } onFailure:^(APIError *error)
    {
        DDLogInfo(@"Failed %@", error.localizedDescription);

        if (failure != nil)
        {
            failure(error);
        }

    }    notify:notification];
}

@end