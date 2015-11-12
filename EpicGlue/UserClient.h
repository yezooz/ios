//
// Created by Marek Mikuliszyn on 19/09/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "APIClient.h"


@interface UserClient : APIClient

+ (UserClient *) instance;

- (void) me;

- (void) loginViaEmail:(NSString *)email andPassword:(NSString *)password;

- (void) registerViaEmail:(NSString *)email andPassword:(NSString *)password;

- (void) registerViaDeviceId:(NSString *)deviceId;

@end