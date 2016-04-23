//
// Created by Marek Mikuliszyn on 10/09/15.
// Copyright (c) 2015-16 OnlyEpicApps. All rights reserved.
//

#import <FHSTwitterEngine/FHSTwitterEngine.h>
#import <StoreKit/StoreKit.h>
#import "UserManager.h"
#import "Plan.h"
#import "User.h"
#import "Constants.h"
#import "Settings.h"
#import "CurrentSession.h"
#import "UserClient.h"
#import "RegisterByEmailRequest.h"
#import "LoginByEmailRequest.h"
#import "LoginByEmailResponse.h"
#import "RefreshProfileResponse.h"
#import "RegisterByEmailResponse.h"
#import "IAPHelper.h"
#import "IAPShare.h"
#import "Analytics.h"
#import "HUDNotification.h"
#import "NSDateFormatter+Custom.h"


@implementation UserManager

+ (instancetype)instance {
    static UserManager *_instance = nil;
    static dispatch_once_t once;

    dispatch_once(&once, ^{
        _instance = [[self alloc] init];

        [_instance setNotifications];

        dispatch_async(dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0), ^{
            if ([_instance isLoggedIn]) {
                [[NSNotificationCenter defaultCenter] postNotificationName:ENRefreshProfileRequest object:nil];
            }
        });
    });

    return _instance;
}

- (bool)isLoggedIn {
    return [[CurrentSession instance] userToken] != nil;
}

- (void)logout {
    [[CurrentSession instance] setCurrentUser:nil];
    [[CurrentSession instance] setUserToken:nil];
}

- (BOOL)hasCompletedOnboarding {
    return [[CurrentSession instance] onboardingComplete];
}

- (void)onboardingComplete {
    return [[CurrentSession instance] setOnboardingComplete:YES];
}

- (NSArray<Plan *> *)getPlans {
    return @[
            [Plan fromJSON:@{
                    @"name" : NSLocalizedString(@"PRO PLAN", nil),
                    @"price" : @(2.99),
                    @"product_id" : @"com.epicglue.plan.pro.1",
                    @"benefits" : @[
                            NSLocalizedString(@"pro benefit 1", nil),
                            NSLocalizedString(@"pro benefit 2", nil),
                            NSLocalizedString(@"pro benefit 3", nil)
                    ]
            }],
            [Plan fromJSON:@{
                    @"name" : NSLocalizedString(@"UNLIMITED PLAN", nil),
                    @"price" : @(14.99),
                    @"product_id" : @"com.epicglue.plan.unlimited.1",
                    @"benefits" : @[
                            NSLocalizedString(@"pro benefit 1", nil),
                            NSLocalizedString(@"pro benefit 2", nil),
                            NSLocalizedString(@"pro benefit 3", nil)
                    ]
            }],
            [Plan fromJSON:@{
                    @"name" : NSLocalizedString(@"FREE PLAN", nil),
                    @"price" : @(0.0),
                    @"product_id" : @"",
                    @"benefits" : @[
                            NSLocalizedString(@"free benefit 1", nil),
                            NSLocalizedString(@"free benefit 2", nil),
                            NSLocalizedString(@"free benefit 3", nil)
                    ]
            }]
    ];
}

- (void)payForPlan:(Plan *)plan {
    [[HUDNotification instance] displayMessage:@"Purchasing"];

    if (![IAPShare sharedHelper].iap) {

        NSSet *dataSet = [[NSSet alloc] initWithObjects:plan.productId, nil];
        [IAPShare sharedHelper].iap = [[IAPHelper alloc] initWithProductIdentifiers:dataSet];
    }

    [IAPShare sharedHelper].iap.production = NO;

    [[IAPShare sharedHelper].iap requestProductsWithCompletion:^(SKProductsRequest *request, SKProductsResponse *response) {
//        for (SKProduct *product in response.products) {
//            NSLog(@"Product %@ = %.2f", product.productIdentifier, [product.price floatValue]);
//        }

        [[IAPShare sharedHelper].iap buyProduct:response.products[0] onCompletion:^(SKPaymentTransaction *trans) {
            switch (trans.transactionState) {
                case SKPaymentTransactionStatePurchased:
                    [self paidForPlan:plan withTransaction:trans];

                    NSLog(@"PAID");
                    break;
                case SKPaymentTransactionStateFailed:
                    [self failedToPayForPlan:plan];
                    [Analytics event:EVPurchaseCancel];

                    NSLog(@"FAILED");
                    break;
                case SKPaymentTransactionStateRestored:
                    [Analytics event:EVPurchaseRestore];

                    NSLog(@"RESTORED");
                    break;
                case SKPaymentTransactionStatePurchasing:
                case SKPaymentTransactionStateDeferred:
                    break;
            }

            [[HUDNotification instance] hide];
        }];
    }];
}

- (void)paidForPlan:(Plan *)plan withTransaction:(SKPaymentTransaction *)transaction {
    [[UserClient instance] payForPlan:plan usingTransaction:transaction];
}

- (void)failedToPayForPlan:(Plan *)plan {

}

- (void)setSelectedSourceId:(NSInteger)sourceId service:(NSString *)service andSubscriptionId:(NSInteger)subscriptionId {
    CurrentSession *session = [CurrentSession instance];
    session.selectedSourceId = sourceId;
    session.selectedServiceShortName = service;
    session.selectedSubscriptionId = subscriptionId;
}

- (User *)user {
    return [User fromJSON:[[CurrentSession instance] currentUser]];
}

- (NSString *)token {
    return [[CurrentSession instance] userToken];
}

- (void)setNotifications {
    [[NSNotificationCenter defaultCenter] addObserverForName:ENRefreshProfileRequest
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification) {
                                                      DDLogInfo(@"%@", ENRefreshProfileRequest);
                                                      [[UserClient instance] me];
                                                  }];

    [[NSNotificationCenter defaultCenter] addObserverForName:ENRefreshProfileSuccess
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification) {
                                                      DDLogInfo(@"%@", ENRefreshProfileSuccess);
                                                      if ([notification.object isKindOfClass:[RefreshProfileResponse class]]) {
                                                          RefreshProfileResponse *res = notification.object;
                                                          [[CurrentSession instance] setCurrentUser:res.userJSON];

                                                          [[NSNotificationCenter defaultCenter] postNotificationName:ENRefreshProfileDone object:nil];
                                                      } else {
                                                          DDLogError(@"%@", @"Object is not RefreshProfileSuccess");
                                                      }
                                                  }];

    [[NSNotificationCenter defaultCenter] addObserverForName:ENRegisterByEmailRequest
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification) {
                                                      DDLogInfo(@"%@", ENRegisterByEmailRequest);
                                                      if ([notification.object isKindOfClass:[RegisterByEmailRequest class]]) {
                                                          RegisterByEmailRequest *req = notification.object;
                                                          [[UserClient instance] registerViaEmail:req.email andPassword:req.password];
                                                      } else {
                                                          DDLogError(@"%@", @"Object is not RegisterByEmailRequest");
                                                      }
                                                  }];

    [[NSNotificationCenter defaultCenter] addObserverForName:ENRegisterByEmailSuccess
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification) {
                                                      DDLogInfo(@"%@", ENRegisterByEmailSuccess);
                                                      if ([notification.object isKindOfClass:[RegisterByEmailResponse class]]) {
                                                          RegisterByEmailResponse *res = notification.object;
                                                          [[CurrentSession instance] setUserToken:res.token];
                                                      } else {
                                                          DDLogError(@"%@", @"Object is not RegisterByEmailResponse");
                                                      }
                                                  }];

    [[NSNotificationCenter defaultCenter] addObserverForName:ENLoginByEmailRequest
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification) {
                                                      DDLogInfo(@"%@", ENLoginByEmailRequest);
                                                      if ([notification.object isKindOfClass:[LoginByEmailRequest class]]) {
                                                          LoginByEmailRequest *req = notification.object;
                                                          [[UserClient instance] loginViaEmail:req.email andPassword:req.password];
                                                      } else {
                                                          DDLogError(@"%@", @"Object is not LoginByEmailRequest");
                                                      }
                                                  }];

    [[NSNotificationCenter defaultCenter] addObserverForName:ENLoginByEmailSuccess
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification) {
                                                      DDLogInfo(@"%@", ENLoginByEmailSuccess);

                                                      [[NSNotificationCenter defaultCenter] postNotificationName:ENRefreshProfileRequest object:nil];

                                                      if ([notification.object isKindOfClass:[LoginByEmailResponse class]]) {
                                                          LoginByEmailResponse *res = notification.object;
                                                          [[CurrentSession instance] setUserToken:res.token];
                                                      } else {
                                                          DDLogError(@"%@", @"Object is not LoginByEmailResponse");
                                                      }
                                                  }];

    [[NSNotificationCenter defaultCenter] addObserverForName:ENPaymentsAcknowledged
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification) {
                                                      DDLogInfo(@"%@", ENPaymentsAcknowledged);

                                                      // Because it's not directly connected with backend, there is a risk
                                                      // that backend reads different list than SKPaymentQueue. It would result
                                                      // in payments server cannot acknowledge. Making another payment would potentially help

                                                      // TODO: Only valid while the queue has observers
                                                      for (SKPaymentTransaction *transaction in [SKPaymentQueue defaultQueue].transactions) {
                                                          [[SKPaymentQueue defaultQueue] finishTransaction:transaction];

                                                          [Analytics event:EVPurchaseAcknowledged withProperties:@{
                                                                  @"product_id" : transaction.payment.productIdentifier,
                                                                  @"transaction_id" : transaction.transactionIdentifier,
                                                                  @"transaction_date" : [[NSDateFormatter ISO8601] stringFromDate:transaction.transactionDate]
                                                          }];
                                                      }

                                                      [Analytics event:EVPurchasesAcknowledged];
                                                  }];
}

@end