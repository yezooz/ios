//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>

@class Source;
@class ServiceProfile;


@interface Subscription : NSObject

@property(readonly) NSString *subscriptionId;
@property(readonly) Source *source;
@property(readonly) ServiceProfile *serviceProfile;
@property(readonly) NSString *filter;
@property(readonly) NSString *value;
@property(readonly) BOOL filterAllowed;
@property(readonly) BOOL valueAllowed;
@property(readonly) NSDate *lastRefreshAt;
@property(readonly) NSString *status;

- (id)initWithJSON:(NSDictionary *)json;

+ (Subscription *)fromJSON:(NSDictionary *)json;

@end