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
#import "CurrentSession.h"
#import "User.h"
#import "RefreshProfileSuccess.h"
#import "RefreshProfileFailure.h"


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

- (void)me {
    [self GET:[self getURLWithSuffix:@"me"] onSuccess:^(JSONResponse *json) {
        @try {
            [User fromJSON:json.dict];
        }
        @catch (NSException *ex) {
            [[NSNotificationCenter defaultCenter] postNotificationName:ENRefreshProfileFailure object:[[RefreshProfileFailure alloc] initWithDict:json.dict]];
            return;
        }

        [[NSNotificationCenter defaultCenter] postNotificationName:ENRefreshProfileSuccess object:[[RefreshProfileSuccess alloc] initWithDict:json.dict]];
    } onFailure:^(APIError *error) {
        DDLogInfo(@"failed %@", error.localizedDescription);

        [[NSNotificationCenter defaultCenter] postNotificationName:ENRefreshProfileFailure object:[[RefreshProfileFailure alloc] init]];
    }    notify:nil];
}

- (void)loginViaEmail:(NSString *)email andPassword:(NSString *)password {

}

- (void)registerViaEmail:(NSString *)email andPassword:(NSString *)password {

}


@end