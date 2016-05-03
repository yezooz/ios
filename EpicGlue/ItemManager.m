// Class managing item lists and synchronizing them with the server
//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015-16 OnlyEpicApps. All rights reserved.
//

#import <UIKit/UIKit.h>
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
#import "CurrentSession.h"

@interface ItemManager ()
@property(nonatomic, strong) dispatch_queue_t itemManagerQueue;
@end

@implementation ItemManager

+ (instancetype)instance {
    static ItemManager *_instance = nil;
    static dispatch_once_t once;

    dispatch_once(&once, ^{
        _instance = [[self alloc] init];
        _instance.readItems = [[ItemHashList alloc] init];
        _instance.currentReadItemList = [[ItemHashList alloc] init];
        _instance.currentItemList = [[ItemList alloc] init];

        _instance.itemManagerQueue = dispatch_queue_create("com.epicglue.item_manager", DISPATCH_QUEUE_SERIAL);

        CurrentSession *session = [CurrentSession instance];
        if (session.selectedTopBarOption == 0) {
            _instance.selectedTab = SelectedTabUnread;
        }
        else {
            _instance.selectedTab = SelectedTabGlued;
        }

        if (session.selectedSubscriptionId != 0) {
            Subscription *s = [Subscription subscriptionWithSubscriptionId:session.selectedSubscriptionId];
            [_instance setNewDataSourceWithSubscription:s];
        }
        else if (session.selectedServiceShortName != nil) {
            Service *s = [[Service alloc] initWithJSON:@{@"short_name" : session.selectedServiceShortName}];
            [_instance setNewDataSourceWithService:s];
        }
        else {
            _instance.dataSource = [[DataSource alloc] init];
            [_instance.dataSource setOnlyNotRead:YES];
        }
    });

    return _instance;
}

- (int)count {
    return (int) [self.currentItemList count];
}

- (void)load {
    [[ItemClient instance] getItems:[self.dataSource buildFilter]
                          onSuccess:nil
                          onFailure:nil
                             notify:nil];
}

- (void)loadDataSource:(DataSource *)dataSource {
    [[ItemClient instance] getItems:[dataSource buildFilter]
                          onSuccess:nil
                          onFailure:nil
                             notify:nil];
}


- (void)loadEarlier {
    dispatch_async(self.itemManagerQueue, ^{
        [self.dataSource setAfter:nil];
        [self.dataSource setBefore:[[self.currentItemList firstItem] createdAt]];
        [self load];

        [Analytics event:EVGetNewerItems];
    });
}

- (void)loadLater {
    dispatch_async(self.itemManagerQueue, ^{
        [self.dataSource setAfter:[[self.currentItemList lastItem] createdAt]];
        [self.dataSource setBefore:nil];
        [self load];

        [Analytics event:EVGetOlderItems];
    });
}

- (void)readAll {
    [[SyncItemClient instance] readAll:self.dataSource
                             onSuccess:^(JSONResponse *json) {
                                 [[NSNotificationCenter defaultCenter] postNotificationName:ENItems object:[[ItemList alloc] init]];
                                 [Analytics event:EVReadAll];
                                 [[HUDNotification instance] hide];
                             }
                             onFailure:^(APIError *error) {
                                 DDLogInfo(@"failed to sync items");
                                 [[HUDNotification instance] hide];
                             }
                                notify:nil];
}

- (void)glueItem:(Item *)item {
    [[HUDNotification instance] displayMessage:@"Glue item"];

    [[SyncItemClient instance] glueItem:item
                              onSuccess:^(JSONResponse *json) {
                                  [Analytics event:EVGlueItem];
                                  [[HUDNotification instance] hide];
                              }
                              onFailure:^(APIError *error) {
                                  DDLogInfo(@"failed to glue item");
                                  [[HUDNotification instance] hide];
                              } notify:nil];
}

- (void)unglueItem:(Item *)item {
    [[HUDNotification instance] displayMessage:@"Unglue item"];

    [[SyncItemClient instance] unglueItem:item
                                onSuccess:^(JSONResponse *json) {
                                    [Analytics event:EVUnglueItem];
                                    [[HUDNotification instance] hide];
                                }
                                onFailure:^(APIError *error) {
                                    DDLogInfo(@"failed to unglue item");
                                    [[HUDNotification instance] hide];
                                }
                                   notify:nil];
}

- (void)addReadItem:(Item *)item {
    if (item == nil) {
        return;
    }

    [self.readItems addHash:item.itemId];
    [self.currentReadItemList addHash:item.itemId];

    [self.dataSource addItemHashToBlacklist:item.itemId];

    // Decrement counters
    BOOL hasUpdated = NO;

    for (NSNumber *key in item.subs) {
        for (Service *service in [[[SubscriptionManager instance] usersList] list]) {
            for (Source *source in service.sources) {
                for (Subscription *subscription in source.subscriptions) {
                    if (subscription.subscriptionId == [key integerValue]) {
                        subscription.counter.value = subscription.counter.value - 1;
                        hasUpdated = YES;

                        break;
                    }
                }
            }
        }
    }

    if (hasUpdated) {
        [[NSNotificationCenter defaultCenter] postNotificationName:ENCounters object:nil];
    }
}

- (void)syncReadItems {
    dispatch_async(self.itemManagerQueue, ^{
        if ([self.readItems count] == 0) {
            return;
        }

        NSArray *synced = [[NSMutableArray alloc] initWithArray:[self.readItems getList] copyItems:YES];

        [[SyncItemClient instance] sync:self.readItems
                              onSuccess:^(JSONResponse *json) {
                                  DDLogInfo(@"synced read items");

                                  for (NSString *hash in synced) {
                                      [self.dataSource removeItemHashFromBlacklist:hash];

                                      [self.readItems removeHash:hash];
                                  }

                                  [Analytics event:EVReadItem];
                              }
                              onFailure:^(APIError *error) {
                                  DDLogInfo(@"failed to sync items");
                              }
                                 notify:nil];
    });
}

// TODO: simplify 3 methods below

- (void)setNewDataSource {
    // Set unsynced items to blacklist
    NSMutableArray *currentBlacklist = [self.dataSource.blacklistItemIDs mutableCopy];

    DataSource *ds = [[DataSource alloc] init];
    [ds setBlacklistItemIDs:currentBlacklist];
    [ds setOnlyNotRead:NO];
    [ds setOnlyPinned:NO];

    if (self.selectedTab == SelectedTabUnread) {
        [ds setOnlyNotRead:YES];
    } else if (self.selectedTab == SelectedTabGlued) {
        [ds setOnlyPinned:YES];
    }

    [self setDataSource:ds];
}

- (void)setNewDataSourceWithSubscription:(Subscription *)subscription {
    // Set unsynced items to blacklist
    NSMutableArray *currentBlacklist = [self.dataSource.blacklistItemIDs mutableCopy];

    DataSource *ds = [[DataSource alloc] init];
    [ds setBlacklistItemIDs:currentBlacklist];
    [ds setOnlyNotRead:NO];
    [ds setOnlyPinned:NO];

    if (self.selectedTab == SelectedTabUnread) {
        [ds setOnlyNotRead:YES];
    } else if (self.selectedTab == SelectedTabGlued) {
        [ds setOnlyPinned:YES];
    }
    [ds addSubscription:subscription];

    [self setDataSource:ds];
}

- (void)setNewDataSourceWithService:(Service *)service {
    // Set unsynced items to blacklist
    NSMutableArray *currentBlacklist = [self.dataSource.blacklistItemIDs mutableCopy];

    DataSource *ds = [[DataSource alloc] init];
    [ds setBlacklistItemIDs:currentBlacklist];
    [ds setOnlyNotRead:NO];
    [ds setOnlyPinned:NO];

    if (self.selectedTab == SelectedTabUnread) {
        [ds setOnlyNotRead:YES];
    } else if (self.selectedTab == SelectedTabGlued) {
        [ds setOnlyPinned:YES];
    }
    [ds addService:service];

    [self setDataSource:ds];
}

- (void)setSelectedTab:(SelectedTab)newSelectedTab {
    _selectedTab = newSelectedTab;

    [self.dataSource setBefore:nil];
    [self.dataSource setAfter:nil];
    [self.dataSource setOnlyNotRead:NO];
    [self.dataSource setOnlyPinned:NO];

    if (_selectedTab == SelectedTabUnread) {
        [self.dataSource setOnlyNotRead:YES];
    } else if (_selectedTab == SelectedTabGlued) {
        [self.dataSource setOnlyPinned:YES];
    }

    [[SubscriptionManager instance] fetchCounters];
}

- (void)setCurrentItemList:(ItemList *)currentItemList {
    _currentItemList = currentItemList;
    // Cleared currentReadItemList
    _currentReadItemList = [[ItemHashList alloc] init];
}

@end