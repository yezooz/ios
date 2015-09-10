//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>

@class Source;
@class ServiceProfile;


@interface Subscription : NSObject

@property(readonly) NSInteger *subscriptionId;
@property(readonly) NSString *icon;
@property(readonly) BOOL filterAllowed;
@property(readonly) NSString *filter;
@property(readonly) BOOL valueAllowed;
@property(readonly) NSString *value;
@property(readonly) NSDate *lastRefreshAt;
@property(readonly) NSString *status;
@property(readonly) NSInteger *count;
@property(readonly) BOOL hasSubscribed;

- (id)initWithJSON:(NSDictionary *)json;

+ (Subscription *)fromJSON:(NSDictionary *)json;

@end