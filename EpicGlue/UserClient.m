#import <FHSTwitterEngine/FHSTwitterEngine.h>
#import <StoreKit/StoreKit.h>
#import "APIError.h"
// Created by Marek Mikuliszyn on 19/09/15.
// Copyright (c) 2015-16 OnlyEpicApps. All rights reserved.
//

#import "UserClient.h"
#import "JSONResponse.h"
#import "Settings.h"
#import "RefreshProfileResponse.h"
#import "Payload.h"
#import "LoginByEmailResponse.h"
#import "RegisterByEmailResponse.h"
#import "RegisterByDeviceIdResponse.h"
#import "Plan.h"
#import "AMPRevenue.h"
#import "Amplitude.h"
#import "Analytics.h"


@implementation UserClient {

}

+ (instancetype)instance {
    static UserClient *_instance = nil;
    static dispatch_once_t once;

    dispatch_once(&once, ^{
        _instance = [[self alloc] init];
    });

    return _instance;
}

- (void)me {
    [self GET:[self getURLWithSuffix:@"me"]
    onSuccess:^(JSONResponse *json) {
        [[NSNotificationCenter defaultCenter] postNotificationName:ENRefreshProfileSuccess object:[RefreshProfileResponse fromJSON:json]];
    }
    onFailure:^(APIError *error) {
        [[NSNotificationCenter defaultCenter] postNotificationName:ENRefreshProfileFailure object:error];
    }
       notify:nil];
}

- (void)loginViaEmail:(NSString *)email andPassword:(NSString *)password {
    Payload *payload = [Payload withDictionary:@{@"email" : email, @"password" : password}];

    [self POST:[self getURLWithSuffix:@"login"]
   withPayload:payload
     onSuccess:^(JSONResponse *json) {
         [[NSNotificationCenter defaultCenter] postNotificationName:ENLoginByEmailSuccess object:[LoginByEmailResponse fromJSON:json]];
     }
     onFailure:^(APIError *error) {
         [[NSNotificationCenter defaultCenter] postNotificationName:ENLoginByEmailFailure object:error];
     }
        notify:nil];
}

- (void)registerViaEmail:(NSString *)email andPassword:(NSString *)password {
    Payload *payload = [Payload withDictionary:@{@"email" : email, @"password" : password}];

    [self POST:[self getURLWithSuffix:@"register/email"]
   withPayload:payload
     onSuccess:^(JSONResponse *json) {
         [[NSNotificationCenter defaultCenter] postNotificationName:ENRegisterByEmailSuccess object:[RegisterByEmailResponse fromJSON:json]];
     }
     onFailure:^(APIError *error) {
         [[NSNotificationCenter defaultCenter] postNotificationName:ENRegisterByEmailFailure object:error];
     }
        notify:nil];
}

- (void)registerViaDeviceId:(NSString *)deviceId {
    Payload *payload = [Payload withDictionary:@{@"device_id" : [[NSUUID UUID] UUIDString]}];

    [self POST:[self getURLWithSuffix:@"register/device"]
   withPayload:payload
     onSuccess:^(JSONResponse *json) {
         [[NSNotificationCenter defaultCenter] postNotificationName:ENRegisterByDeviceIdSuccess object:[RegisterByDeviceIdResponse fromJSON:json]];
     }
     onFailure:^(APIError *error) {
         [[NSNotificationCenter defaultCenter] postNotificationName:ENRegisterByDeviceIdFailure object:error];
     }
        notify:nil];
}

- (void)payForPlan:(Plan *)plan usingTransaction:(SKPaymentTransaction *)transaction {
    NSData *receiptData = [NSData dataWithContentsOfURL:[[NSBundle mainBundle] appStoreReceiptURL]];

    [self POST:[self getURLWithSuffix:@"payment/pay"]
   withPayload:[Payload withDictionary:@{
           @"receipt" : receiptData.base64Encode
   }]
     onSuccess:^(JSONResponse *json) {
         [[NSNotificationCenter defaultCenter] postNotificationName:ENPaymentsAcknowledged object:nil];
     }
     onFailure:^(APIError *error) {
         NSLog(@"Payment failed %@", error.localizedDescription);
     }
        notify:nil];

    // Analytics
    [Analytics event:EVPurchase withProperties:@{
            @"value" : plan.price,
            @"productId" : plan.productId,
    }];

    AMPRevenue *revenue = [[AMPRevenue revenue] setProductIdentifier:plan.productId];
    [revenue setQuantity:1];
    [revenue setPrice:plan.price];
    [revenue setReceipt:receiptData];
    [[Amplitude instance] logRevenueV2:revenue];
}

@end