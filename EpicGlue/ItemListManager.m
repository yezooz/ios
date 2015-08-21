//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <UIKit/UIKit.h>
#import <CocoaLumberjack/DDLogMacros.h>
#import "ItemListManager.h"
#import "ItemList.h"
#import "DataSource.h"
#import "Connector.h"
#import "Filter.h"
#import "Item.h"
#import "FilterList.h"
#import "Settings.h"
#import "Analytics.h"

@implementation ItemListManager {

@private
    DataSource *_dataSource;
    ItemList *_currentItemList;
    BOOL _inProgress;
    Connector *_conn;
    NSMutableSet *_readItems;
}

@synthesize dataSource = _dataSource;
@synthesize currentItemList = _currentItemList;
@synthesize inProgress = _inProgress;
@synthesize conn = _conn;
@synthesize readItems = _readItems;

+ (ItemListManager *)instance {
    static ItemListManager *_instance = nil;

    @synchronized (self) {
        if (_instance == nil) {
            _instance = [[self alloc] init];
            _instance.conn = [Connector instance];
            _instance.readItems = [NSMutableSet set];
        }
    }

    return _instance;
}

+ (ItemListManager *)initWithDataSource:(DataSource *)ds {
    ItemListManager *manager = [ItemListManager instance];
    manager.dataSource = ds;

    return manager;
}

- (int)count {
    return [[self.dataSource itemList] count];
}

- (void)loadEarlier {
    Filter *filter = [[Filter alloc] init];
    filter.key = @"before";
    filter.value = [[self.dataSource.itemList firstItem] itemId];

    [[self.dataSource additionalFilters] purgeBeforeAfterFilters];
    [[self.dataSource additionalFilters] addFilter:filter];

    [self.dataSource fetch];
    [Analytics event:EventGetNewerItems];
}

- (void)loadLater {
    Filter *filter = [[Filter alloc] init];
    filter.key = @"after";
    filter.value = [[self.dataSource.itemList lastItem] itemId];

    [[self.dataSource additionalFilters] purgeBeforeAfterFilters];
    [[self.dataSource additionalFilters] addFilter:filter];

    [self.dataSource fetch];
    [Analytics event:EventGetOlderItems];
}

- (void)newDataSource:(DataSource *)data {
    self.dataSource = data;
}

- (void)addReadItem:(NSString *)hash {
    [self.readItems addObject:hash];
    [Analytics event:EventReadItem];

    if ([self.readItems count] >= 10) {
        [self syncReadItems];
        self.readItems = [NSMutableSet set];
    }
}

- (void)syncReadItems {
    if ([self.readItems count] == 0) {
        return;
    }

    NSArray *toSync = [[self.readItems copy] allObjects];

    DDLogInfo(@"syncing %@", toSync);

    NSString *url = [NSString stringWithFormat:@"%@/item/read", ApiServer];
    [_conn sendPOST:url withPayload:@{@"items" : [toSync componentsJoinedByString:@","]} success:^(NSDictionary *json) {
        DDLogInfo(@"synced read items");
    }       failure:^(NSError *error) {
        DDLogInfo(@"failed to sync items");

        [self.readItems addObjectsFromArray:toSync];
    }];
}


@end