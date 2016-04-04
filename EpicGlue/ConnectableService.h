//
// Created by Marek Mikuliszyn on 04/04/16.
// Copyright (c) 2016 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>

@protocol ConnectableService <NSObject>
+ (NSString *)name;

- (NSString *)authUrl;

- (void)processResponse:(NSDictionary *)response;

@optional
- (NSString *)clientId;

- (NSString *)clientSecret;

- (NSString *)callbackUrl;

- (NSString *)accessTokenUrl;
@end