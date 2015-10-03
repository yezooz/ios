//
// Created by Marek Mikuliszyn on 19/09/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "APIClient.h"


@interface UserClient : APIClient

+ (UserClient *)instance;

- (NSURL *)getURL;

- (void)me;

- (void)loginViaEmail;
- (void)registerViaEmail;


@end