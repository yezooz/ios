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
#import "CurrentSession.h"

@implementation ItemManager
{

@private
    ItemList *_currentItemList;
    ItemHashList *_readItems;
    DataSource *_dataSource;
    NSString *_selectedTab;
    ItemHashList *_currentReadItemList;
}

@synthesize currentItemList = _currentItemList;
@synthesize currentReadItemList = _currentReadItemList;
@synthesize readItems = _readItems;
@synthesize dataSource = _dataSource;

@synthesize selectedTab = _selectedTab;


+ (ItemManager *) instance
{
    static ItemManager *_instance = nil;

    @synchronized (self)
    {
        if (_instance == nil)
        {
            _instance = [[self alloc] init];

            _instance.readItems = [[ItemHashList alloc] init];
            _instance.currentReadItemList = [[ItemHashList alloc] init];
            _instance.currentItemList = [[ItemList alloc] init];

            CurrentSession *session = [CurrentSession instance];
            if (session.selectedTopBarOption == 0)
            {
                _instance.selectedTab = TabUnread;
            }
            else if (session.selectedTopBarOption == 1)
            {
                _instance.selectedTab = TabPin;
            }
            else
            {
                _instance.selectedTab = TabSearch;
            }

            if (session.selectedSubscriptionId != 0)
            {
                Subscription *s = [[Subscription alloc] initWithJSON:@{@"id" : @(session.selectedSubscriptionId)}];
                [_instance setNewDataSourceWithSubscription:s];
            }
            else if (session.selectedServiceShortName != nil)
            {
                Service *s = [[Service alloc] initWithJSON:@{@"short_name" : session.selectedServiceShortName}];
                [_instance setNewDataSourceWithService:s];
            }
            else
            {
                _instance.dataSource = [[DataSource alloc] init];
                [_instance.dataSource setOnlyNotRead:YES];
            }

            [_instance setNotifications];
        }
    }

    return _instance;
}

- (void) setNotifications
{

}

- (int) count
{
    return (int) [self.currentItemList count];
}

- (void) load
{
    [[ItemClient instance] getItems:[self.dataSource buildFilter] onSuccess:nil onFailure:nil notify:nil];
}

- (void) loadWithNotification:(id <Notification>)notification;
{
    [[ItemClient instance] getItems:[self.dataSource buildFilter] onSuccess:nil onFailure:nil notify:notification];
}

- (void) loadEarlier
{
    dispatch_async(dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0), ^
    {
        [self.dataSource setAfter:nil];
        [self.dataSource setBefore:[[self.currentItemList firstItem] createdAt]];
        [self load];

        [Analytics event:EVGetNewerItems];
    });
}

- (void) loadLater
{
    dispatch_async(dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0), ^
    {
        [self.dataSource setAfter:[[self.currentItemList lastItem] createdAt]];
        [self.dataSource setBefore:nil];
        [self load];

        [Analytics event:EVGetOlderItems];
    });
}

- (void) readAll
{
    [[SyncItemClient instance] readAll:self.dataSource onSuccess:^(JSONResponse *json)
    {
        [[NSNotificationCenter defaultCenter] postNotificationName:NewItemsNotification object:[[ItemList alloc] init]];
        [Analytics event:EVReadAll];
    }                        onFailure:^(APIError *error)
    {
        DDLogInfo(@"failed to sync items");
    }                           notify:[[HUDNotification alloc] initWithView:[[[[[UIApplication sharedApplication] delegate] window] rootViewController] view]]];
}

- (void) pinItem:(Item *)item
{
    [[SyncItemClient instance] pinItem:item onSuccess:^(JSONResponse *json)
    {
        [Analytics event:EVPinItem];
    }                        onFailure:^(APIError *error)
    {
        DDLogInfo(@"failed to pin item");
    }                           notify:[[HUDNotification alloc] initWithView:[[[[[UIApplication sharedApplication] delegate] window] rootViewController] view]]];
}

- (void) unpinItem:(Item *)item
{
    [[SyncItemClient instance] unpinItem:item onSuccess:^(JSONResponse *json)
    {
        [Analytics event:EVUnpinItem];
    }                          onFailure:^(APIError *error)
    {
        DDLogInfo(@"failed to pin item");
    }                             notify:[[HUDNotification alloc] initWithView:[[[[[UIApplication sharedApplication] delegate] window] rootViewController] view]]];
}

- (void) addReadItem:(Item *)item
{
    if (item == nil)
    {
        return;
    }

    [self.readItems addHash:item.itemId];
    [self.currentReadItemList addHash:item.itemId];

    [self.dataSource addItemHashToBlacklist:item.itemId];

    // Decrement counters
    BOOL hasUpdated = NO;

    for (NSNumber *key in item.subs)
    {
        for (Service *service in [[[SubscriptionManager instance] usersList] list])
        {
            for (Source *source in service.sources)
            {
                for (Subscription *subscription in source.subscriptions)
                {
                    if ([subscription.subscriptionId isEqualToNumber:key])
                    {
                        subscription.counter.value = @([subscription.counter.value longValue] - 1);
                        hasUpdated = YES;

                        break;
                    }
                }
            }
        }
    }

    if (hasUpdated)
    {
        [[NSNotificationCenter defaultCenter] postNotificationName:CountersUpdatedNotification object:nil];
    }
}

- (void) syncReadItems
{
//    dispatch_async(dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0), ^{
    if ([self.readItems count] == 0)
    {
        return;
    }

    NSArray *synced = [[NSMutableArray alloc] initWithArray:[self.readItems getList] copyItems:YES];

    [[SyncItemClient instance] sync:self.readItems onSuccess:^(JSONResponse *json)
    {
        DDLogInfo(@"synced read items");

        for (NSString *hash in synced)
        {
            [self.dataSource removeItemHashFromBlacklist:hash];

            [self.readItems removeHash:hash];
        }

        [Analytics event:EVReadItem];

    }                     onFailure:^(APIError *error)
    {
        DDLogInfo(@"failed to sync items");
    }                        notify:nil];
//    });
}

// TODO: simplify 3 methods below

- (void) setNewDataSource
{
    // Set unsynced items to blacklist
    NSMutableArray *currentBlacklist = [self.dataSource.blacklistItemIDs mutableCopy];

    DataSource *ds = [[DataSource alloc] init];
    [ds setBlacklistItemIDs:currentBlacklist];
    [ds setOnlyNotRead:NO];
    [ds setOnlyPinned:NO];

    if ([self.selectedTab isEqualToString:TabUnread])
    {
        [ds setOnlyNotRead:YES];
    } else if ([self.selectedTab isEqualToString:TabPin])
    {
        [ds setOnlyPinned:YES];
    } else
    {

    }

    [self setDataSource:ds];
}

- (void) setNewDataSourceWithSubscription:(Subscription *)subscription
{
    // Set unsynced items to blacklist
    NSMutableArray *currentBlacklist = [self.dataSource.blacklistItemIDs mutableCopy];

    DataSource *ds = [[DataSource alloc] init];
    [ds setBlacklistItemIDs:currentBlacklist];
    [ds setOnlyNotRead:NO];
    [ds setOnlyPinned:NO];

    if ([self.selectedTab isEqualToString:TabUnread])
    {
        [ds setOnlyNotRead:YES];
    } else if ([self.selectedTab isEqualToString:TabPin])
    {
        [ds setOnlyPinned:YES];
    } else
    {

    }
    [ds addSubscription:subscription];

    [self setDataSource:ds];
}

- (void) setNewDataSourceWithService:(Service *)service
{
    // Set unsynced items to blacklist
    NSMutableArray *currentBlacklist = [self.dataSource.blacklistItemIDs mutableCopy];

    DataSource *ds = [[DataSource alloc] init];
    [ds setBlacklistItemIDs:currentBlacklist];
    [ds setOnlyNotRead:NO];
    [ds setOnlyPinned:NO];

    if ([self.selectedTab isEqualToString:TabUnread])
    {
        [ds setOnlyNotRead:YES];
    } else if ([self.selectedTab isEqualToString:TabPin])
    {
        [ds setOnlyPinned:YES];
    } else
    {

    }
    [ds addService:service];

    [self setDataSource:ds];
}

- (void) setSelectedTab:(NSString *)selectedTab
{
    _selectedTab = selectedTab;

    [self.dataSource setBefore:nil];
    [self.dataSource setAfter:nil];
    [self.dataSource setOnlyNotRead:NO];
    [self.dataSource setOnlyPinned:NO];

    if ([selectedTab isEqualToString:TabUnread])
    {
        [self.dataSource setOnlyNotRead:YES];
    } else if ([selectedTab isEqualToString:TabPin])
    {
        [self.dataSource setOnlyPinned:YES];
    } else
    {

    }
}

- (void) setCurrentItemList:(ItemList *)currentItemList
{
    _currentItemList = currentItemList;
    // Cleared currentReadItemList
    _currentReadItemList = [[ItemHashList alloc] init];
}

@end