//
// Created by Marek Mikuliszyn on 04/04/16.
// Copyright (c) 2016 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>

@protocol ConnectableService <NSObject>
+ (NSString *)name;

- (NSURL *)authUrl;

- (void)processResponse:(NSDictionary *)response;

- (void)setToken:(NSString *)token;

- (void)setUser:(NSDictionary *)user;

- (NSDictionary *)toPayload;

@optional
- (NSString *)clientId;

- (NSString *)clientSecret;

- (NSString *)tokenType;

- (NSString *)scope;

- (NSString *)expiresIn;

- (NSString *)callbackUrl;

- (NSURL *)accessTokenUrl;

- (void)setRefreshToken:(NSString *)token;
@end