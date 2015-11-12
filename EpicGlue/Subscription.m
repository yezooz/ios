//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Kiwi/KWValue.h>
#import "Subscription.h"
#import "Counter.h"


@implementation Subscription
{

@private
    NSNumber *_subscriptionId;
    NSString *_value;
    NSDate *_lastRefreshAt;
    NSString *_status;
    BOOL _hasSubscribed;
    NSString *_icon;
    Counter *_counter;
}
@synthesize subscriptionId = _subscriptionId;
@synthesize value = _value;
@synthesize lastRefreshAt = _lastRefreshAt;
@synthesize status = _status;
@synthesize hasSubscribed = _hasSubscribed;
@synthesize icon = _icon;

@synthesize counter = _counter;

- (id) initWithJSON:(NSDictionary *)json
{
    self = [super self];
    _subscriptionId = json[@"id"];
    _icon = json[@"icon"];
    _value = json[@"value"];
//    _lastRefreshAt = [DateParser dateFromString:[json objectForKey:@"last_refresh_at"]];

    // TODO: fix
//    _hasSubscribed = (BOOL) json[@"has_subscribed"];
    _hasSubscribed = YES;

    // Assigned to 0 to trigger KV observer later
    _counter = [[Counter alloc] initWithValue:@0];

    return self;
}

+ (Subscription *) fromJSON:(NSDictionary *)json
{
    return [[Subscription alloc] initWithJSON:json];
}


@end