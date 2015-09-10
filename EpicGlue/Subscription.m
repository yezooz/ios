//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Kiwi/KWValue.h>
#import "Subscription.h"
#import "Source.h"
#import "ServiceProfile.h"
#import "DateParser.h"


@implementation Subscription {

@private
    NSInteger *_subscriptionId;
    NSString *_filter;
    NSString *_value;
    NSDate *_lastRefreshAt;
    NSString *_status;
    BOOL _filterAllowed;
    BOOL _valueAllowed;
    NSInteger *_count;
    BOOL _hasSubscribed;
    NSString *_icon;
}
@synthesize subscriptionId = _subscriptionId;
@synthesize filter = _filter;
@synthesize value = _value;
@synthesize lastRefreshAt = _lastRefreshAt;
@synthesize status = _status;
@synthesize filterAllowed = _filterAllowed;
@synthesize valueAllowed = _valueAllowed;
@synthesize count = _count;
@synthesize hasSubscribed = _hasSubscribed;

@synthesize icon = _icon;

- (id)initWithJSON:(NSDictionary *)json {
    self = [super self];
    _subscriptionId = [[json objectForKey:@"id"] integerValue];
    _icon = [json objectForKey:@"icon"];
    _filter = [json objectForKey:@"filter"];
    _value = [json objectForKey:@"value"];
    _filterAllowed = (BOOL) [json objectForKey:@"filter_allowed"];
    _valueAllowed = (BOOL) [json objectForKey:@"value_allowed"];
//    _lastRefreshAt = [DateParser dateFromString:[json objectForKey:@"last_refresh_at"]];
//    _count = [[json objectForKey:@"count"] integerValue];
    _hasSubscribed = (BOOL) [json objectForKey:@"has_subscribed"];

    return self;
}

+ (Subscription *)fromJSON:(NSDictionary *)json {
    return [[Subscription alloc] initWithJSON:json];
}


@end