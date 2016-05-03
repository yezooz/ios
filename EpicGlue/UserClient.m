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
        [[NSNotificationCenter defaultCenter] postNotificationName:ENRefreshProfileResponse object:[RefreshProfileResponse fromJSON:json]];
    }
    onFailure:^(APIError *error) {
        [[NSNotificationCenter defaultCenter] postNotificationName:ENRefreshProfileResponse object:[RefreshProfileResponse fromError:error]];
    }];
}

- (void)registerDeviceId:(NSString *)deviceId {
    Payload *payload = [Payload withDictionary:@{@"device_id" : [[NSUUID UUID] UUIDString]}];

    [self POST:[self getURLWithSuffix:@"register/device"]
   withPayload:payload
     onSuccess:^(JSONResponse *json) {
         [[NSNotificationCenter defaultCenter] postNotificationName:ENRegisterByDeviceIdResponse object:[RegisterByDeviceIdResponse fromJSON:json]];
     }
     onFailure:^(APIError *error) {
         [[NSNotificationCenter defaultCenter] postNotificationName:ENRegisterByDeviceIdResponse object:[RegisterByDeviceIdResponse fromError:error]];
     }];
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
     }];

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