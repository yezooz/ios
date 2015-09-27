//
// Created by Marek Mikuliszyn on 16/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <CocoaLumberjack/DDLogMacros.h>
#import <AFNetworking/AFHTTPRequestOperationManager.h>
#import "APIClient.h"
#import "APIError.h"
#import "Payload.h"
#import "Response.h"
#import "Notification.h"
#import "JSONResponse.h"
#import "Analytics.h"
#import "Settings.h"

const NSString *TOKEN = @"eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjN9.vadcNxZayE24VrIigrGFGSQR-QtznGnvRHjR2Kxkiv4";
//const NSString *TOKEN = @"eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjF9.MDXkHSfqu1c-M8KQAl8yx3EnNxNzI_49pnKrZdkHNpI";

@implementation APIClient {

@private
    AFHTTPRequestOperationManager *_manager;
}
@synthesize manager = _manager;

+ (APIClient *)instance {
    static APIClient *_instance = nil;

    @synchronized (self) {
        if (_instance == nil) {
            _instance = [[self alloc] init];
        }
    }

    return _instance;
}

- (AFHTTPRequestOperationManager *)newManager {
    _manager = [AFHTTPRequestOperationManager manager];
    _manager.requestSerializer = [AFJSONRequestSerializer serializer];
    _manager.requestSerializer.timeoutInterval = 10;
    [_manager.requestSerializer setValue:TOKEN forHTTPHeaderField:@"Token"];

    return _manager;
}

- (NSURL *)getURL {
    return nil;
}

- (NSURL *)getURLWithSuffix:(NSString *)suffix {
    return [NSURL URLWithString:[NSString stringWithFormat:@"%@/%@/%@", ApiServer, ApiVersion, suffix]];
}

- (void)GET:(NSURL *)url
  onSuccess:(void (^)(JSONResponse *json))success
  onFailure:(void (^)(APIError *error))failure {
    [self GET:url onSuccess:success onFailure:failure notify:nil];
}

- (void)GET:(NSURL *)url
  onSuccess:(void (^)(JSONResponse *json))success
  onFailure:(void (^)(APIError *error))failure
     notify:(id <Notification>)notification {

    if (notification != nil) {
        [notification display];
    }

    DDLogInfo(@"GET %@", [url absoluteString]);

    [self newManager];
    [self.manager GET:[url absoluteString] parameters:nil success:^(AFHTTPRequestOperation *operation, id json) {
        if (success != nil) {
            JSONResponse *response = nil;
            if ([json isKindOfClass:[NSDictionary class]]) {
                response = [[JSONResponse alloc] initWithDict:json];
            } else {
                response = [[JSONResponse alloc] initWithArray:json];
            }

            success(response);
        }

        if (notification != nil) {
            [notification hide];
        }
    }         failure:^(AFHTTPRequestOperation *operation, NSError *error) {
        if (failure != nil) {
            failure((APIError *) error);
        }

        if (notification != nil) {
            [notification hide];
        }

        [Analytics event:EventAPIFail];
    }];
}

- (void)POST:(NSURL *)url
 withPayload:(Payload *)payload
   onSuccess:(void (^)(JSONResponse *json))success
   onFailure:(void (^)(APIError *error))failure {
    [self POST:url withPayload:payload onSuccess:success onFailure:failure notify:nil];
}

- (void)POST:(NSURL *)url
 withPayload:(Payload *)payload
   onSuccess:(void (^)(JSONResponse *json))success
   onFailure:(void (^)(APIError *error))failure
      notify:(id <Notification>)notification {

    if (notification != nil) {
        [notification display];
    }

    DDLogInfo(@"POST %@", [url absoluteString]);

    [self newManager];
    if (payload != nil) {
        self.manager.requestSerializer = [AFJSONRequestSerializer serializer];
    }

    [self.manager POST:[url absoluteString] parameters:payload success:^(AFHTTPRequestOperation *operation, id json) {
        if (success != nil) {
            success(json);
        }

        if (notification != nil) {
            [notification hide];
        }
    }          failure:^(AFHTTPRequestOperation *operation, NSError *error) {
        DDLogInfo(@"Error: %@", error);

        if (failure != nil) {
            failure((APIError *) error);
        }

        if (notification != nil) {
            [notification hide];
        }

        [Analytics event:EventAPIFail];
    }];
}

- (void)DELETE:(NSURL *)url
 withPayload:(Payload *)payload
   onSuccess:(void (^)(JSONResponse *json))success
   onFailure:(void (^)(APIError *error))failure {
    [self DELETE:url withPayload:payload onSuccess:success onFailure:failure notify:nil];
}

- (void)DELETE:(NSURL *)url
 withPayload:(Payload *)payload
   onSuccess:(void (^)(JSONResponse *json))success
   onFailure:(void (^)(APIError *error))failure
      notify:(id <Notification>)notification {

    if (notification != nil) {
        [notification display];
    }

    DDLogInfo(@"DELETE %@", [url absoluteString]);

    [self newManager];
    if (payload != nil) {
        self.manager.requestSerializer = [AFJSONRequestSerializer serializer];
    }

    [self.manager DELETE:[url absoluteString] parameters:payload success:^(AFHTTPRequestOperation *operation, id json) {
        if (success != nil) {
            success(json);
        }

        if (notification != nil) {
            [notification hide];
        }
    }          failure:^(AFHTTPRequestOperation *operation, NSError *error) {
        DDLogInfo(@"Error: %@", error);

        if (failure != nil) {
            failure((APIError *) error);
        }

        if (notification != nil) {
            [notification hide];
        }

        [Analytics event:EventAPIFail];
    }];
}

- (NSURL *)buildURLWith:(NSString *)path {
    return [NSURL URLWithString:[NSString stringWithFormat:@"%@%@", ApiServer, path]];
}


@end