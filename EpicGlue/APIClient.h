//
// Created by Marek Mikuliszyn on 16/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "Connector.h"

@class APIError;
@class Notification;
@class Payload;
@protocol Response;


@interface APIClient : Connector

- (void) GET:(void (^)(id json))success
     onFailure:(void (^)(APIError *error))failure;
- (void) GET:(void (^)(id<Response> json))success
     onFailure:(void (^)(APIError *error))failure
withNotification:(Notification*)notification;

- (void) POST:(Payload *)payload
       onSuccess:(void (^)(id<Response> json))success
       onFailure:(void (^)(APIError *error))failure;
- (void) POST:(Payload *)payload
        onSuccess:(void (^)(id<Response> json))success
        onFailure:(void (^)(APIError *error))failure
withNotification:(Notification*)notification;
@end