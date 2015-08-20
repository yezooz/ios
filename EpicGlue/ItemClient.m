//
// Created by Marek Mikuliszyn on 16/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "ItemClient.h"
#import "ItemList.h"
#import "APIError.h"
#import "Filter.h"
#import "FilterList.h"
#import "Settings.h"
#import "Item.h"
#import "JSONResponse.h"
#import "Mixpanel.h"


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

- (NSString *)getAllPath {
    return @"/items";
}

- (NSURL *)getURL {
    NSString *url;

//    if (self.mainFilter == nil) {
//        url = [NSString stringWithFormat:@"%@", [self getAllPath]];
//    }
//    else if (self.mainFilter.subscription != nil) {
//        url = [NSString stringWithFormat:@"/items/service/%@/%@", self.mainFilter.subscription.source.service.shortName, self.mainFilter.subscription.subscriptionId];
//    }
//    else if (self.mainFilter.service != nil) {
//        url = [NSString stringWithFormat:@"/service/%@", self.mainFilter.service.shortName];
//    }
//    else {
//        url = [NSString stringWithFormat:@"%@", [self getAllPath]];
//        NSLog(@"notification posted");
//    }
//
//    if ([self.additionalFilters count] > 0) {
//        NSMutableArray *params = [NSMutableArray array];
//        for (Filter *filter in [self.additionalFilters getFilters]) {
//            [params addObject:[NSString stringWithFormat:@"%@=%@", filter.key, [filter.value urlEncodedString]]];
//        }
//
//        if ([params count] > 0) {
//            url = [NSString stringWithFormat:@"%@?%@", url, [params componentsJoinedByString:@"&"]];
//        }
//    }

    url = [NSString stringWithFormat:@"%@", [self getAllPath]];

    return [NSURL URLWithString:[NSString stringWithFormat:@"%@%@", ApiServer, url]];
}

- (void)getAll:(void (^)(ItemList *items))success onFailure:(void (^)(APIError *error))failure notify:(id <Notification>)notification {
    [self GET:[self getURL] onSuccess:^(JSONResponse *json) {
        ItemList *items = [[ItemList alloc] init];
        [items setItems:[[json getResponse] objectForKey:@"data"]];

        if ([items count] == 0) {
            NSLog(@"Nothing to add");
            return;
        }

        NSLog(@"Added %d items", [items count]);
        [[NSNotificationCenter defaultCenter] postNotificationName:NewItemsNotification object:items];

        if (success != nil) {
            success(items);
        }

        Mixpanel *mixpanel = [Mixpanel sharedInstance];
        [mixpanel track:@"Items Loaded" properties:nil];
    } onFailure:^(APIError *error) {
        NSLog(@"failed %@", error.localizedDescription);

        if (failure != nil) {
            failure(error);
        }
    } notify:notification];

}

@end