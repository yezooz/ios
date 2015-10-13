//
// Created by Marek Mikuliszyn on 10/09/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "SubscriptionList.h"
#import "Subscription.h"
#import "Service.h"


@implementation SubscriptionList {

@private
    NSMutableArray *_list;
}
@synthesize list = _list;

- (id)init {
    self = [super init];
    if (self) {
        self.list = [NSMutableArray array];
    }

    return self;
}

- (Service *)serviceAtIndex:(NSInteger)index {
    
    return [self.list objectAtIndex:index];
    
//      return self.list[(NSUInteger) ((int) index -1)];
//    if (index==0)
//    {
//        return self.list[(NSUInteger) ((int) index)];
//    }
//    else
//    {
//        return self.list[(NSUInteger) ((int) index -1)];
//    }
}

- (void)addService:(Service *)service {
    [self.list addObject:service];
}

- (NSInteger)count {
    return [self.list count];
}

@end