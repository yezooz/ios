//
// Created by Marek Mikuliszyn on 10/09/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "SubscriptionManager.h"
#import "SubscriptionList.h"
#import "Constants.h"
#import "SubscriptionClient.h"


@implementation SubscriptionManager {

@private
    SubscriptionList *_list;
}
@synthesize list = _list;

+ (SubscriptionManager *)instance {
    static SubscriptionManager *_instance = nil;

    @synchronized (self) {
        if (_instance == nil) {
            _instance = [[self alloc] init];
        }
    }

    return _instance;
}

- (void)fetchPublic {
    return [[SubscriptionClient instance] getServices];
}

- (void)fetchUsers{
    return [[SubscriptionClient instance] getUserSubscriptions];
}

@end