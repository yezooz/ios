//
// Created by Marek Mikuliszyn on 19/09/15.
// Copyright (c) 2015-16 OnlyEpicApps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "APIClient.h"

@class Plan;


@interface UserClient : APIClient

+ (instancetype)instance;

- (void)me;

//- (void)loginViaEmail:(NSString *)email andPassword:(NSString *)password;

//- (void)registerViaEmail:(NSString *)email andPassword:(NSString *)password;

- (void)registerViaDeviceId:(NSString *)deviceId;

- (void)payForPlan:(Plan *)plan usingTransaction:(SKPaymentTransaction *)transaction;

@end