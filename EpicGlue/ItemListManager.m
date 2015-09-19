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
#import "Subscription.h"
#import "Service.h"
#import "HUDNotification.h"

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
    [[ItemClient instance] getItems:[NSURL URLWithString:[NSString stringWithFormat:@"%@/items?q=%@", ApiServer, [self.dataSource buildFilter]]] onSuccess:nil onFailure:nil notify:nil];
}

- (void)loadWithNotification:(id<Notification>)notification; {
    [[ItemClient instance] getItems:[NSURL URLWithString:[NSString stringWithFormat:@"%@/items?q=%@", ApiServer, [self.dataSource buildFilter]]] onSuccess:nil onFailure:nil notify:notification];
}

- (void)loadEarlier {
    [self.dataSource setAfter:nil];
    [self.dataSource setBefore:[[self.currentItemList firstItem] createdAt]];
    [self load];
}

- (void)loadLater {
    [self.dataSource setAfter:[[self.currentItemList lastItem] createdAt]];
    [self.dataSource setBefore:nil];
    [self load];
}

- (void)readAll {
    [[SyncItemClient instance] readAll:self.dataSource onSuccess:^() {
        DDLogInfo(@"read all items");

        self.readItems = [[ItemHashList alloc] init];

        [[NSNotificationCenter defaultCenter] postNotificationName:NewItemsNotification object:[[ItemList alloc] init]];
    } onFailure:^(APIError *error) {
        DDLogInfo(@"failed to sync items");
    } notify:[[HUDNotification alloc] initWithView:[[[[[UIApplication sharedApplication] delegate] window] rootViewController] view]]];
}

- (void)addReadItem:(NSString *)hash {
    [self.readItems addHash:hash];

    [self.dataSource addItemHashToBlacklist:hash];

    [Analytics event:EventReadItem];
}

- (void)syncReadItems {
    if ([self.readItems count] == 0) {
//        DDLogDebug(@"Nothing to sync");
        return;
    }

    DDLogInfo(@"syncing %@", [self.readItems getList]);

    NSArray *synced = [[NSMutableArray alloc] initWithArray:[self.readItems getList] copyItems:YES];

    [[SyncItemClient instance] sync:self.readItems onSuccess:^() {
        DDLogInfo(@"synced read items");

        for (NSString *hash in synced) {
            [self.dataSource removeItemHashFromBlacklist:hash];

            [self.readItems removeHash:hash];

            DDLogInfo(@"removed from %@ blacklist", hash);
        }

        self.readItems = [[ItemHashList alloc] init];

    } onFailure:^(APIError *error) {
        DDLogInfo(@"failed to sync items");
    } notify:nil];
}

- (void)setNewDataSource {
    NSMutableArray *currentBlacklist = [self.dataSource.blacklistItemIDs mutableCopy];

    DataSource *ds = [[DataSource alloc] init];
    [ds setBlacklistItemIDs:currentBlacklist];
    [ds setOnlyNotRead:YES];


    [self setDataSource:ds];
}


- (void)setNewDataSourceWithSubscription:(Subscription *)subscription {
    NSMutableArray *currentBlacklist = [self.dataSource.blacklistItemIDs mutableCopy];

    DataSource *ds = [[DataSource alloc] init];
    [ds setBlacklistItemIDs:currentBlacklist];
    [ds setOnlyNotRead:YES];
    [ds addSubscription:subscription];

    [self setDataSource:ds];
}

- (void)setNewDataSourceWithService:(Service *)service {
    NSMutableArray *currentBlacklist = [self.dataSource.blacklistItemIDs mutableCopy];

    DataSource *ds = [[DataSource alloc] init];
    [ds setBlacklistItemIDs:currentBlacklist];
    [ds setOnlyNotRead:YES];
    [ds addService:service];

    [self setDataSource:ds];
}

@end