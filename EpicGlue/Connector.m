//
//  Connector.m
//  EpicGlue
//
//  Created by Marek on 14/03/2015.
//  Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <MBProgressHUD/MBProgressHUD.h>
#import "Connector.h"

#import "AFNetworking.h"
#import "Settings.h"
#import "Subscription.h"
#import "Source.h"

@implementation Connector

+ (Connector *)instance {
    static Connector *_instance = nil;

    @synchronized (self) {
        if (_instance == nil) {
            _instance = [[self alloc] init];
        }
    }

    return _instance;
}

- (NSDictionary *)sendGET:(NSString *)url
                  success:(void (^)(id json))success
                  failure:(void (^)(NSError *error))failure {

    if ([UIApplication sharedApplication].keyWindow.rootViewController.view != nil) {
        [MBProgressHUD showHUDAddedTo:[UIApplication sharedApplication].keyWindow.rootViewController.view animated:YES];
    }

    AFHTTPRequestOperationManager *manager = [AFHTTPRequestOperationManager manager];
    manager.requestSerializer = [AFJSONRequestSerializer serializer];
    manager.requestSerializer.timeoutInterval = 5;
    [manager GET:url parameters:nil success:^(AFHTTPRequestOperation *operation, id json) {
//        NSLog(@"JSON: %@", json);
        success(json);

        [MBProgressHUD hideHUDForView:[UIApplication sharedApplication].keyWindow.rootViewController.view animated:YES];
    }    failure:^(AFHTTPRequestOperation *operation, NSError *error) {
        NSLog(@"Error: %@", error);

        failure(error);

        UIView *view = [UIApplication sharedApplication].keyWindow.rootViewController.view;
        if (view != nil) {
            [MBProgressHUD hideHUDForView:view animated:YES];

            if (error.code == NSURLErrorTimedOut) {
                MBProgressHUD *hud = [[MBProgressHUD alloc] initWithView:view];
                [view addSubview:hud];
                hud.customView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"37x-Checkmark.png"]];

                // Custom Mode
                hud.mode = MBProgressHUDModeCustomView;
//                hud.delegate = self;
                hud.labelText = @"Timeout";
                [hud show:YES];
                [hud hide:YES afterDelay:2];
            }
            else {
                MBProgressHUD *hud = [[MBProgressHUD alloc] initWithView:view];
                [view addSubview:hud];
//                hud.customView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"37x-Checkmark.png"]];

                // Custom Mode
                hud.mode = MBProgressHUDModeCustomView;
                //                hud.delegate = self;
                hud.labelText = error.localizedDescription;
                [hud show:YES];
                [hud hide:YES afterDelay:2];
            }
        }
    }];

    return [NSDictionary dictionary];
}

- (NSDictionary *)sendPOST:(NSString *)url
               withPayload:(NSDictionary *)payload
                   success:(void (^)(NSDictionary *json))success
                   failure:(void (^)(NSError *error))failure {
    AFHTTPRequestOperationManager *manager = [AFHTTPRequestOperationManager manager];
    manager.requestSerializer = [AFJSONRequestSerializer serializer];
    [manager POST:url parameters:payload success:^(AFHTTPRequestOperation *operation, id json) {
        NSLog(@"JSON: %@", json);
        if (success != nil) {
            success(json);
        }
    }     failure:^(AFHTTPRequestOperation *operation, NSError *error) {
        NSLog(@"Error: %@", error);
        if (failure != nil) {
            failure(error);
        }
    }];

    return [NSDictionary dictionary];
}

- (void)getUserSubscriptions {
    NSString *url = [NSString stringWithFormat:@"%@/%@", ApiServer, @"subscriptions"];

    [self sendGET:url success:^(NSArray *data) {
//        NSLog(@"%@", data);

        NSMutableArray *arr = [NSMutableArray array];
        for (NSDictionary *json in data) {
            [arr addObject:[Subscription fromJSON:[json objectForKey:@"subscription"]]];
        }

        if ([arr count] == 0) {
            return;
        }

        [[NSNotificationCenter defaultCenter] postNotificationName:SubscriptionsProcessedNotification object:[arr copy]];
    } failure:^(NSError *error) {

    }];
}

- (void)getServices {
    Connector *conn = [Connector instance];
    NSString *url = [NSString stringWithFormat:@"%@%@", ApiServer, @"sources"];

    [conn sendGET:url success:^(NSArray *data) {
        NSMutableArray *arr = [NSMutableArray array];
        for (NSDictionary *json in data) {
            [arr addObject:[Source fromJSON:json]];
        }

        if ([arr count] == 0) {
            return;
        }

        [[NSNotificationCenter defaultCenter] postNotificationName:SubscriptionsProcessedNotification object:[arr copy]];
    } failure:^(NSError *error) {

    }];
}


@end
