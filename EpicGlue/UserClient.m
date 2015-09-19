//
// Created by Marek Mikuliszyn on 19/09/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "UserClient.h"
#import "Constants.h"


@implementation UserClient {

}

+ (UserClient *)instance {
    static UserClient *_instance = nil;

    @synchronized (self) {
        if (_instance == nil) {
            _instance = [[self alloc] init];
        }
    }

    return _instance;
}

- (NSURL *)getURL {
    return [self getURLWithSuffix:@"me"];
}

@end