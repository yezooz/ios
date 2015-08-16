//
// Created by Marek Mikuliszyn on 16/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "APIClient.h"
#import "APIError.h"
#import "Notification.h"
#import "Payload.h"
#import "Response.h"


@implementation APIClient {

}
- (void)GET:(void (^)(id json))success onFailure:(void (^)(APIError *error))failure {
    [self GET:success onFailure:failure withNotification:nil];
}

- (void)GET:(void (^)(id <Response> json))success onFailure:(void (^)(APIError *error))failure withNotification:(Notification *)notification {

}

- (void)POST:(Payload *)payload onSuccess:(void (^)(id <Response> json))success onFailure:(void (^)(APIError *error))failure {
    [self POST:payload onSuccess:success onFailure:failure withNotification:nil];
}

- (void)POST:(Payload *)payload onSuccess:(void (^)(id <Response> json))success onFailure:(void (^)(APIError *error))failure withNotification:(Notification *)notification {

}


@end