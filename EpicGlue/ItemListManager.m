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
#import "ItemClient.h"
#import "ItemHashList.h"
#import "SyncItemClient.h"

@implementation ItemListManager {

@private
    ItemList *_currentItemList;
    BOOL _inProgress;
    ItemHashList *_readItems;
}

@synthesize currentItemList = _currentItemList;
@synthesize inProgress = _inProgress;
@synthesize readItems = _readItems;

+ (ItemListManager *)instance {
    static ItemListManager *_instance = nil;

    @synchronized (self) {
        if (_instance == nil) {
            _instance = [[self alloc] init];
            _instance.readItems = [[ItemHashList alloc] init];
        }
    }

    return _instance;
}

- (int)count {
    return [self.currentItemList count];
}

- (void)loadAll {

}

- (void)loadEarlier {
    [[ItemClient instance] getNewerThan:[self.currentItemList firstItem] onSuccess:^(ItemList *list) {
        if ([list count] > 0) {
            [self.currentItemList prependItems:list];
        }
    } onFailure:^(APIError *error) {

    } notify:nil];

    [Analytics event:EventGetNewerItems];
}

- (void)loadLater {
    [[ItemClient instance] getOlderThan:[self.currentItemList firstItem] onSuccess:^(ItemList *list) {
        if ([list count] > 0) {
            [self.currentItemList appendItems:list];
        }
    } onFailure:nil notify:nil];

    [Analytics event:EventGetOlderItems];
}

- (void)addReadItem:(NSString *)hash {
    [self.readItems addHash:hash];
    [Analytics event:EventReadItem];

    if ([self.readItems count] % 10 == 0) {
        [self syncReadItems];
        self.readItems = [[ItemHashList alloc] init];
    }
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
            [self.readItems removeHash:hash];
        }

    } onFailure:^(APIError *error) {
        DDLogInfo(@"failed to sync items");
    } notify:nil];
}


@end