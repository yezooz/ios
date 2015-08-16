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

- (id)initWithJSON:(NSDictionary *)json {
    self = [super self];
    _source = [Source fromJSON:[json objectForKey:@"source"]];
    if ([json objectForKey:@"profile"] != nil) {
        _serviceProfile = [ServiceProfile fromJSON:[json objectForKey:@"profile"]];
    }
    _subscriptionId = [json objectForKey:@"id"];
    _filter = [json objectForKey:@"filter"];
    _value = [json objectForKey:@"value"];
    _filterAllowed = (BOOL) [json objectForKey:@"filter_allowed"];
    _valueAllowed = (BOOL) [json objectForKey:@"value_allowed"];
    _lastRefreshAt = [DateParser dateFromString:[json objectForKey:@"last_refresh_at"]];

    return self;
}

+ (Subscription *)fromJSON:(NSDictionary *)json {
    return [[Subscription alloc] initWithJSON:json];
}


@end