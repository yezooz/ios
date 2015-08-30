//
// Created by Marek Mikuliszyn on 30/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "PinItemClient.h"
#import "Notification.h"
#import "APIError.h"
#import "ItemHashList.h"


@implementation PinItemClient {

}
+ (PinItemClient *)instance {
    static PinItemClient *_instance = nil;

    @synchronized (self) {
        if (_instance == nil) {
            _instance = [[self alloc] init];
        }
    }

    return _instance;
}
@end