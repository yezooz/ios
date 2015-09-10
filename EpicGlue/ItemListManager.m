//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <UIKit/UIKit.h>
#import <CocoaLumberjack/DDLogMacros.h>
#import "ItemListManager.h"
#import "ItemList.h"
#import "Item.h"
#import "Settings.h"
#import "Analytics.h"
#import "DataSource.h"
#import "ItemClient.h"
#import "ItemHashList.h"
#import "SyncItemClient.h"
#import "Notification.h"

@implementation ItemListManager {

@private
    ItemList *_currentItemList;
    ItemHashList *_readItems;
    DataSource *_dataSource;
}

@synthesize currentItemList = _currentItemList;
@synthesize readItems = _readItems;
@synthesize dataSource = _dataSource;

+ (ItemListManager *)instance {
    static ItemListManager *_instance = nil;

    @synchronized (self) {
        if (_instance == nil) {
            _instance = [[self alloc] init];

            _instance.dataSource = [[DataSource alloc] init];
            [_instance.dataSource setOnlyNotRead:YES];

            _instance.readItems = [[ItemHashList alloc] init];
        }
    }

    return _instance;
}

- (int)count {
    return [self.currentItemList count];
}

- (void)load {
    // TODO: jak to kurwa *ItemListManager ?!?!?
    NSURL *fetchURL = [NSURL URLWithString:[NSString stringWithFormat:@"%@/items?q=%@", ApiServer, [self.dataSource buildFilter]]];
    [[ItemClient instance] getItems:fetchURL onSuccess:nil onFailure:nil notify:nil];
}

- (void)loadWithNotification:(id<Notification>)notification; {
    [[ItemClient instance] getItems:[NSURL URLWithString:[NSString stringWithFormat:@"%@/items?q=%@", ApiServer, [self.dataSource buildFilter]]] onSuccess:nil onFailure:nil notify:notification];
}

- (void)loadEarlier {
    [self.dataSource setAfter:nil];
    [self.dataSource setBefore:[[self.currentItemList lastItem] createdAt]];
    [self load];
}

- (void)loadLater {
    [self.dataSource setAfter:[[self.currentItemList lastItem] createdAt]];
    [self.dataSource setBefore:nil];
    [self load];
}

- (void)addReadItem:(NSString *)hash {
    [self.readItems addHash:hash];
    [self.dataSource addItemHashToBlacklist:hash];

    [Analytics event:EventReadItem];
}

- (void)syncReadItems {
    if ([self.readItems count] == 0) {
        return;
    }

    DDLogInfo(@"syncing %@", [self.readItems getList]);

    NSArray *synced = [[self.readItems getList] copy];

    [[SyncItemClient instance] sync:synced onSuccess:^() {
        DDLogInfo(@"synced read items");

        for (NSString *hash in synced) {
            [self.dataSource removeItemHashFromBlacklist:hash];

            [self.readItems removeHash:hash];
        }

        self.readItems = [[ItemHashList alloc] init];

    } onFailure:^(APIError *error) {
        DDLogInfo(@"failed to sync items");
    } notify:nil];
}


@end