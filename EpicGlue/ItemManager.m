// Class managing item lists and synchronizing them with the server
//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <UIKit/UIKit.h>
#import <CocoaLumberjack/DDLogMacros.h>
#import "ItemManager.h"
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
#import "SubscriptionManager.h"
#import "SubscriptionList.h"
#import "Source.h"
#import "Counter.h"

@implementation ItemManager {

@private
    ItemList *_currentItemList;
    ItemHashList *_readItems;
    DataSource *_dataSource;
    NSString *_selectedTab;
}

@synthesize currentItemList = _currentItemList;
@synthesize readItems = _readItems;
@synthesize dataSource = _dataSource;

@synthesize selectedTab = _selectedTab;

+ (ItemManager *)instance {
    static ItemManager *_instance = nil;

    @synchronized (self) {
        if (_instance == nil) {
            _instance = [[self alloc] init];

            _instance.dataSource = [[DataSource alloc] init];
            [_instance.dataSource setOnlyNotRead:YES];

            _instance.readItems = [[ItemHashList alloc] init];

            _instance.currentItemList = [[ItemList alloc] init];

            _instance.selectedTab = TabUnread;
        }
    }

    return _instance;
}

- (int)count {
    return [self.currentItemList count];
}

- (void)load {
    [[ItemClient instance] getItems:[self.dataSource buildFilter] onSuccess:nil onFailure:nil notify:nil];
}

- (void)loadWithNotification:(id <Notification>)notification; {
    [[ItemClient instance] getItems:[self.dataSource buildFilter] onSuccess:nil onFailure:nil notify:notification];
}

- (void)loadEarlier {
    dispatch_async(dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0), ^{
        [self.dataSource setAfter:nil];
        [self.dataSource setBefore:[[self.currentItemList firstItem] createdAt]];
        [self load];
    });
}

- (void)loadLater {
    dispatch_async(dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0), ^{
        [self.dataSource setAfter:[[self.currentItemList lastItem] createdAt]];
        [self.dataSource setBefore:nil];
        [self load];
    });
}

- (void)readAll {
    [[SyncItemClient instance] readAll:self.dataSource onSuccess:^() {
        self.readItems = [[ItemHashList alloc] init];

        [[NSNotificationCenter defaultCenter] postNotificationName:NewItemsNotification object:[[ItemList alloc] init]];
        [Analytics event:EventReadAll];
    } onFailure:^(APIError *error) {
        DDLogInfo(@"failed to sync items");
    } notify:[[HUDNotification alloc] initWithView:[[[[[UIApplication sharedApplication] delegate] window] rootViewController] view]]];
}

- (void)pinItem:(Item *)item {
    [[SyncItemClient instance] pinItem:item onSuccess:^() {
        [Analytics event:EventPinItem];
    } onFailure:^(APIError *error) {
        DDLogInfo(@"failed to pin item");
    } notify:[[HUDNotification alloc] initWithView:[[[[[UIApplication sharedApplication] delegate] window] rootViewController] view]]];
}

- (void)unpinItem:(Item *)item {
    [[SyncItemClient instance] unpinItem:item onSuccess:^() {
        [Analytics event:EventUnpinItem];
    } onFailure:^(APIError *error) {
        DDLogInfo(@"failed to pin item");
    } notify:[[HUDNotification alloc] initWithView:[[[[[UIApplication sharedApplication] delegate] window] rootViewController] view]]];
}

- (void)addReadItem:(Item *)item {
    if (item == nil) {
        return;
    }

    [self.readItems addHash:item.itemId];

    [self.dataSource addItemHashToBlacklist:item.itemId];

    // Decrement counters
    BOOL hasUpdated = NO;

    for (NSNumber *key in item.subs) {
        for (Service *service in [[[SubscriptionManager instance] usersList] list]) {
            for (Source *source in service.sources) {
                for (Subscription *subscription in source.subscriptions) {
                    if ([[subscription.subscriptionId stringValue] isEqualToString:[key stringValue]]) {
                        subscription.counter.value = @([subscription.counter.value longValue] - 1);
                        hasUpdated = YES;

                        break;
                    }
                }
            }
        }
    }

    if (hasUpdated) {
        [[NSNotificationCenter defaultCenter] postNotificationName:CountersUpdatedNotification object:nil];
    }
}

- (void)syncReadItems {
    dispatch_async(dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0), ^{
        if ([self.readItems count] == 0) {
            return;
        }

        NSArray *synced = [[NSMutableArray alloc] initWithArray:[self.readItems getList] copyItems:YES];

        [[SyncItemClient instance] sync:self.readItems onSuccess:^() {
            DDLogInfo(@"synced read items");

            for (NSString *hash in synced) {
                [self.dataSource removeItemHashFromBlacklist:hash];

                [self.readItems removeHash:hash];

//                DDLogInfo(@"removed from %@ blacklist", hash);
            }

            self.readItems = [[ItemHashList alloc] init];

            [Analytics event:EventReadItem];

        } onFailure:^(APIError *error) {
            DDLogInfo(@"failed to sync items");
        } notify:nil];
    });
}

// TODO: simplify 3 methods below

- (void)setNewDataSource {
    // Set unsynced items to blacklist
    NSMutableArray *currentBlacklist = [self.dataSource.blacklistItemIDs mutableCopy];

    DataSource *ds = [[DataSource alloc] init];
    [ds setBlacklistItemIDs:currentBlacklist];
    if ([self.selectedTab isEqualToString:TabUnread]) {
        [ds setOnlyNotRead:YES];
        [ds setOnlyPinned:NO];
    } else if ([self.selectedTab isEqualToString:TabPin]) {
        [ds setOnlyNotRead:NO];
        [ds setOnlyPinned:YES];
    } else {
        [ds setOnlyNotRead:NO];
        [ds setOnlyPinned:NO];
    }

    [self setDataSource:ds];
}

- (void)setNewDataSourceWithSubscription:(Subscription *)subscription {
    // Set unsynced items to blacklist
    NSMutableArray *currentBlacklist = [self.dataSource.blacklistItemIDs mutableCopy];

    DataSource *ds = [[DataSource alloc] init];
    [ds setBlacklistItemIDs:currentBlacklist];
    if ([self.selectedTab isEqualToString:TabUnread]) {
        [ds setOnlyNotRead:YES];
        [ds setOnlyPinned:NO];
    } else if ([self.selectedTab isEqualToString:TabPin]) {
        [ds setOnlyNotRead:NO];
        [ds setOnlyPinned:YES];
    } else {
        [ds setOnlyNotRead:NO];
        [ds setOnlyPinned:NO];
    }
    [ds addSubscription:subscription];

    [self setDataSource:ds];
}

- (void)setNewDataSourceWithService:(Service *)service {
    // Set unsynced items to blacklist
    NSMutableArray *currentBlacklist = [self.dataSource.blacklistItemIDs mutableCopy];

    DataSource *ds = [[DataSource alloc] init];
    [ds setBlacklistItemIDs:currentBlacklist];
    if ([self.selectedTab isEqualToString:TabUnread]) {
        [ds setOnlyNotRead:YES];
        [ds setOnlyPinned:NO];
    } else if ([self.selectedTab isEqualToString:TabPin]) {
        [ds setOnlyNotRead:NO];
        [ds setOnlyPinned:YES];
    } else {
        [ds setOnlyNotRead:NO];
        [ds setOnlyPinned:NO];
    }
    [ds addService:service];

    [self setDataSource:ds];
}

- (void)setSelectedTab:(NSString *)selectedTab {
    _selectedTab = selectedTab;

    if ([selectedTab isEqualToString:TabUnread]) {
        [self.dataSource setOnlyNotRead:YES];
        [self.dataSource setOnlyPinned:NO];
    } else if ([selectedTab isEqualToString:TabPin]){
        [self.dataSource setOnlyNotRead:NO];
        [self.dataSource setOnlyPinned:YES];
    } else {
        [self.dataSource setOnlyNotRead:NO];
        [self.dataSource setOnlyPinned:NO];
    }
}

@end