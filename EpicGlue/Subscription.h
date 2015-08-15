//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>

@class Source;
@class ServiceProfile;


@interface Subscription : NSObject

@property(nonatomic) NSString *subscriptionId;
@property(nonatomic) Source *source;
@property(nonatomic) ServiceProfile *serviceProfile;
@property(nonatomic) NSString *filter;
@property(nonatomic) NSString *value;
@property (nonatomic) BOOL filterAllowed;
@property (nonatomic) BOOL valueAllowed;
@property(nonatomic) NSDate *lastRefreshAt;
@property(nonatomic) NSString *status;

+ (Subscription *)fromJSON:(NSDictionary *)json;

@end