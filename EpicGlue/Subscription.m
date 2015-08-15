//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "Subscription.h"
#import "Source.h"
#import "ServiceProfile.h"
#import "DateParser.h"


@implementation Subscription {

@private
    NSString *_subscriptionId;
    Source *_source;
    ServiceProfile *_serviceProfile;
    NSString *_filter;
    NSString *_value;
    NSDate *_lastRefreshAt;
    NSString *_status;
    BOOL _filterAllowed;
    BOOL _valueAllowed;
}
@synthesize subscriptionId = _subscriptionId;
@synthesize source = _source;
@synthesize serviceProfile = _serviceProfile;
@synthesize filter = _filter;
@synthesize value = _value;
@synthesize lastRefreshAt = _lastRefreshAt;
@synthesize status = _status;

@synthesize filterAllowed = _filterAllowed;
@synthesize valueAllowed = _valueAllowed;

+ (Subscription *)fromJSON:(NSDictionary *)json {
    Subscription *sub = [[Subscription alloc] init];
    sub.source = [Source fromJSON:[json objectForKey:@"source"]];
    if ([json objectForKey:@"profile"] != nil) {
        sub.serviceProfile = [ServiceProfile fromJSON:[json objectForKey:@"profile"]];
    }
    sub.subscriptionId = [json objectForKey:@"id"];
//    sub.filter = [json objectForKey:@"filter"];
//    sub.value = [json objectForKey:@"value"];
//    sub.filterAllowed = (BOOL) [json objectForKey:@"filter_allowed"];
//    sub.valueAllowed = (BOOL) [json objectForKey:@"value_allowed"];
//    sub.lastRefreshAt = [DateParser dateFromString:[json objectForKey:@"last_refresh_at"]];

    return sub;
}


@end