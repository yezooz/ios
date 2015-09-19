//
// Created by Marek Mikuliszyn on 10/09/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "UserManager.h"
#import "Plan.h"
#import "User.h"


@implementation UserManager {

@private
    User *_user;
}

@synthesize user = _user;

+ (UserManager *)instance {
    static UserManager *_instance = nil;

    @synchronized (self) {
        if (_instance == nil) {
            _instance = [[self alloc] init];
            _instance.user = [[User alloc] init];
        }
    }

    return _instance;
}
@end