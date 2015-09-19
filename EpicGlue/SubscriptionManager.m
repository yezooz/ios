//
// Created by Marek Mikuliszyn on 10/09/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "SubscriptionManager.h"
#import "SubscriptionList.h"
#import "Constants.h"
#import "SubscriptionClient.h"
#import "DDLogMacros.h"
#import "Settings.h"


@implementation SubscriptionManager {

@private
    SubscriptionList *_everythingList;
    SubscriptionList *_usersList;
}

@synthesize everythingList = _everythingList;
@synthesize usersList = _usersList;

+ (SubscriptionManager *)instance {
    static SubscriptionManager *_instance = nil;

    @synchronized (self) {
        if (_instance == nil) {
            _instance = [[self alloc] init];
            _instance.everythingList = [[SubscriptionList alloc] init];
            _instance.usersList = [[SubscriptionList alloc] init];

            [_instance setNotifications];
        }
    }

    return _instance;
}

- (void)setNotifications {
    [[NSNotificationCenter defaultCenter] addObserverForName:SubscriptionsProcessedNotification
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification) {
                                                      DDLogInfo(SubscriptionsProcessedNotification);

                                                      self.usersList = notification.object;
                                                  }];

    [[NSNotificationCenter defaultCenter] addObserverForName:ServicesProcessedNotification
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification) {
                                                      DDLogInfo(ServicesProcessedNotification);

                                                      self.everythingList = notification.object;
                                                  }];
}

- (void)fetch {
    [[SubscriptionClient instance] getLists];
}

- (SubscriptionList *)getAll {
    return self.everythingList;
}

- (SubscriptionList *)getUsers {
    return self.usersList;
}

@end