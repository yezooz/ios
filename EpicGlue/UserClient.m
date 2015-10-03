#import "APIError.h"
#import "APIError.h"//
// Created by Marek Mikuliszyn on 19/09/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "UserClient.h"
#import "UserManager.h"
#import "JSONResponse.h"
#import "DDLogMacros.h"
#import "Settings.h"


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

- (void)me {
    [self GET:[self getURLWithSuffix:@"me"] onSuccess:^(JSONResponse *json) {
        [[UserManager instance] parseMe:json.dict];
    } onFailure:^(APIError *error) {
        DDLogInfo(@"failed %@", error.localizedDescription);
    }    notify:nil];
}

- (void)loginViaEmail {

}

- (void)registerViaEmail {

}


@end