//
// Created by Marek Mikuliszyn on 16/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <CocoaLumberjack/DDLogMacros.h>
#import <AFNetworking/AFHTTPRequestOperationManager.h>
#import "APIClient.h"
#import "APIError.h"
#import "Payload.h"
#import "Notification.h"
#import "JSONResponse.h"
#import "Analytics.h"
#import "Settings.h"
#import "UserManager.h"
#import "AMPDeviceInfo.h"


@implementation APIClient
{

@private
    AFHTTPRequestOperationManager *_manager;
    AMPDeviceInfo *_deviceInfo;
    int _inFlight;
}
@synthesize manager = _manager;
@synthesize deviceInfo = _deviceInfo;

@synthesize inFlight = _inFlight;

+ (APIClient *) instance
{
    static APIClient *_instance = nil;

    @synchronized (self)
    {
        if (_instance == nil)
        {
            _instance = [[self alloc] init];

            _instance.inFlight = 0;
        }
    }

    return _instance;
}

- (AFHTTPRequestOperationManager *) newManager
{
    _manager = [AFHTTPRequestOperationManager manager];
    _manager.requestSerializer = [AFJSONRequestSerializer serializer];
    _manager.requestSerializer.HTTPMethodsEncodingParametersInURI = [NSSet setWithObjects:@"GET", @"HEAD", nil];
    _manager.requestSerializer.timeoutInterval = 5;
    _manager.responseSerializer.acceptableContentTypes = [NSSet setWithObjects:@"application/json", @"text/plain", nil];
    if ([[UserManager instance] token] != nil)
    {
        [_manager.requestSerializer setValue:[[UserManager instance] token] forHTTPHeaderField:@"Token"];
    }

    return _manager;
}

- (NSURL *) getURL
{
    return nil;
}

- (NSURL *) getURLWithSuffix:(NSString *)suffix
{
    return [NSURL URLWithString:[NSString stringWithFormat:@"%@/%@/%@", ApiServer, ApiVersion, suffix]];
}

- (void) GET:(NSURL *)url
   onSuccess:(void (^)(JSONResponse *json))success
   onFailure:(void (^)(APIError *error))failure
{
    [self GET:url onSuccess:success onFailure:failure notify:nil];
}

- (void) GET:(NSURL *)url
   onSuccess:(void (^)(JSONResponse *json))success
   onFailure:(void (^)(APIError *error))failure
      notify:(id <Notification>)notification
{

    if (notification != nil)
    {
        [notification display];
    }

    NSString *joinKey = @"&";
    if ([[url absoluteString] rangeOfString:@"?"].location == NSNotFound)
    {
        joinKey = @"?";
    }

    if (_deviceInfo == nil)
    {
        _deviceInfo = [[AMPDeviceInfo alloc] init];
    }

    NSString *strUrl = @"";
    strUrl = [NSString stringWithFormat:@"%@%@=%@&", strUrl, @"device_id", [[NSUUID UUID] UUIDString]];
    strUrl = [NSString stringWithFormat:@"%@%@=%@&", strUrl, @"platform", @"ios"];
    strUrl = [NSString stringWithFormat:@"%@%@=%@&", strUrl, @"os_name", [_deviceInfo osName]];
    strUrl = [NSString stringWithFormat:@"%@%@=%@&", strUrl, @"os_version", [_deviceInfo osVersion]];
    strUrl = [NSString stringWithFormat:@"%@%@=%@&", strUrl, @"app_version", [_deviceInfo appVersion]];
    strUrl = [NSString stringWithFormat:@"%@%@=%@&", strUrl, @"device_model", [_deviceInfo model]];
    strUrl = [NSString stringWithFormat:@"%@%@=%@&", strUrl, @"device_manufacturer", [_deviceInfo manufacturer]];
    strUrl = [NSString stringWithFormat:@"%@%@=%@&", strUrl, @"carrier", [_deviceInfo carrier]];
    strUrl = [NSString stringWithFormat:@"%@%@=%@&", strUrl, @"country", [_deviceInfo country]];
    strUrl = [NSString stringWithFormat:@"%@%@=%@", strUrl, @"language", [_deviceInfo language]];
    strUrl = [strUrl stringByAddingPercentEncodingWithAllowedCharacters:[NSCharacterSet URLQueryAllowedCharacterSet]];

    DDLogInfo(@"GET %@", url);

    self.inFlight++;
    [[UIApplication sharedApplication] setNetworkActivityIndicatorVisible:YES];

    [self newManager];
    [self.manager GET:[NSString stringWithFormat:@"%@%@%@", [url absoluteString], joinKey, strUrl] parameters:nil success:^(AFHTTPRequestOperation *operation, id json)
    {
        if (success != nil)
        {
            success([JSONResponse fromJSON:json]);
        }

        if (notification != nil)
        {
            [notification hide];
        }

        self.inFlight--;
        if (self.inFlight == 0)
        {
            [[UIApplication sharedApplication] setNetworkActivityIndicatorVisible:NO];
        }
    }         failure:^(AFHTTPRequestOperation *operation, NSError *error)
    {
        if (failure != nil)
        {
            failure((APIError *) error);
        }

        if (notification != nil)
        {
            [notification hide];
        }

        self.inFlight--;
        if (self.inFlight == 0)
        {
            [[UIApplication sharedApplication] setNetworkActivityIndicatorVisible:NO];
        }
        [Analytics event:EVAPIFail];
    }];
}

- (void) POST:(NSURL *)url
  withPayload:(Payload *)payload
    onSuccess:(void (^)(JSONResponse *json))success
    onFailure:(void (^)(APIError *error))failure
{
    [self POST:url withPayload:payload onSuccess:success onFailure:failure notify:nil];
}

- (void) POST:(NSURL *)url
  withPayload:(Payload *)payload
    onSuccess:(void (^)(JSONResponse *json))success
    onFailure:(void (^)(APIError *error))failure
       notify:(id <Notification>)notification
{

    if (notification != nil)
    {
        [notification display];
    }

    DDLogInfo(@"POST %@", [url absoluteString]);

    [self newManager];

    NSDictionary *dictPayload = nil;
    if (payload != nil)
    {
        dictPayload = payload.dict;
    }

    self.inFlight++;
    [[UIApplication sharedApplication] setNetworkActivityIndicatorVisible:YES];

    [self.manager POST:[url absoluteString] parameters:dictPayload success:^(AFHTTPRequestOperation *operation, id json)
    {
        if (success != nil)
        {
            success([JSONResponse fromJSON:json]);
        }

        if (notification != nil)
        {
            [notification hide];
        }

        if (self.inFlight-- == 0)
        {
            [[UIApplication sharedApplication] setNetworkActivityIndicatorVisible:NO];
        }
    }          failure:^(AFHTTPRequestOperation *operation, NSError *error)
    {
        if (failure != nil && operation.responseObject != nil)
        {
            APIError *err = [APIError errorWithDomain:@"com.onlyepicapps.epicglue.api" code:operation.response.statusCode userInfo:@{NSLocalizedDescriptionKey : [operation.responseObject objectForKey:@"error"]}];
            failure(err);
        } else if (failure != nil)
        {
            failure(error);
        }

        if (notification != nil)
        {
            [notification hide];
        }

        if (self.inFlight-- == 0)
        {
            [[UIApplication sharedApplication] setNetworkActivityIndicatorVisible:NO];
        }
        [Analytics event:EVAPIFail];
    }];
}

- (void) PUT:(NSURL *)url
 withPayload:(Payload *)payload
   onSuccess:(void (^)(JSONResponse *json))success
   onFailure:(void (^)(APIError *error))failure
{
    [self PUT:url withPayload:payload onSuccess:success onFailure:failure notify:nil];
}

- (void) PUT:(NSURL *)url
 withPayload:(Payload *)payload
   onSuccess:(void (^)(JSONResponse *json))success
   onFailure:(void (^)(APIError *error))failure
      notify:(id <Notification>)notification
{

    if (notification != nil)
    {
        [notification display];
    }

    DDLogInfo(@"POST %@", [url absoluteString]);

    [self newManager];

    NSDictionary *dictPayload = nil;
    if (payload != nil)
    {
        dictPayload = payload.dict;
    }

    self.inFlight++;
    [[UIApplication sharedApplication] setNetworkActivityIndicatorVisible:YES];

    [self.manager PUT:[url absoluteString] parameters:dictPayload success:^(AFHTTPRequestOperation *operation, id json)
    {
        if (success != nil)
        {
            success([JSONResponse fromJSON:json]);
        }

        if (notification != nil)
        {
            [notification hide];
        }

        if (self.inFlight-- == 0)
        {
            [[UIApplication sharedApplication] setNetworkActivityIndicatorVisible:NO];
        }
    }         failure:^(AFHTTPRequestOperation *operation, NSError *error)
    {
        if (failure != nil && operation.responseObject != nil)
        {
            APIError *err = [APIError errorWithDomain:@"com.onlyepicapps.epicglue.api" code:operation.response.statusCode userInfo:@{NSLocalizedDescriptionKey : [operation.responseObject objectForKey:@"error"]}];
            failure(err);
        } else if (failure != nil)
        {
            failure(error);
        }

        if (notification != nil)
        {
            [notification hide];
        }

        if (self.inFlight-- == 0)
        {
            [[UIApplication sharedApplication] setNetworkActivityIndicatorVisible:NO];
        }
        [Analytics event:EVAPIFail];
    }];
}

- (void) DELETE:(NSURL *)url
    withPayload:(Payload *)payload
      onSuccess:(void (^)(JSONResponse *json))success
      onFailure:(void (^)(APIError *error))failure
{
    [self DELETE:url withPayload:payload onSuccess:success onFailure:failure notify:nil];
}

- (void) DELETE:(NSURL *)url
    withPayload:(Payload *)payload
      onSuccess:(void (^)(JSONResponse *json))success
      onFailure:(void (^)(APIError *error))failure
         notify:(id <Notification>)notification
{

    if (notification != nil)
    {
        [notification display];
    }

    DDLogInfo(@"DELETE %@", [url absoluteString]);

    [self newManager];

    NSDictionary *dictPayload = nil;
    if (payload != nil)
    {
        dictPayload = payload.dict;
    }

    self.inFlight++;
    [[UIApplication sharedApplication] setNetworkActivityIndicatorVisible:YES];

    [self.manager DELETE:[url absoluteString] parameters:dictPayload success:^(AFHTTPRequestOperation *operation, id json)
    {
        if (success != nil)
        {
            success(json);
        }

        if (notification != nil)
        {
            [notification hide];
        }

        if (self.inFlight-- == 0)
        {
            [[UIApplication sharedApplication] setNetworkActivityIndicatorVisible:NO];
        }
    }            failure:^(AFHTTPRequestOperation *operation, NSError *error)
    {
        DDLogInfo(@"Error: %@", error);

        if (failure != nil)
        {
            failure((APIError *) error);
        }

        if (notification != nil)
        {
            [notification hide];
        }

        if (self.inFlight-- == 0)
        {
            [[UIApplication sharedApplication] setNetworkActivityIndicatorVisible:NO];
        }

        [Analytics event:EVAPIFail];
    }];
}

- (NSURL *) buildURLWith:(NSString *)path
{
    return [NSURL URLWithString:[NSString stringWithFormat:@"%@%@", ApiServer, path]];
}


@end