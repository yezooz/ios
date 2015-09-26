//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Kiwi/KWValue.h>
#import "Subscription.h"
#import "Source.h"
#import "ServiceProfile.h"
#import "DateParser.h"
#import "Counter.h"


@implementation Subscription {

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

- (id)initWithJSON:(NSDictionary *)json {
    self = [super self];
    _subscriptionId = [json objectForKey:@"id"];
    _icon = [json objectForKey:@"icon"];
    _value = [json objectForKey:@"value"];
//    _lastRefreshAt = [DateParser dateFromString:[json objectForKey:@"last_refresh_at"]];
    _hasSubscribed = (BOOL) [json objectForKey:@"has_subscribed"];

    // Assigned to 0 to trigger KV observer later
    _counter = [[Counter alloc] initWithValue:[NSNumber numberWithInt:0]];

    return self;
}

+ (Subscription *)fromJSON:(NSDictionary *)json {
    return [[Subscription alloc] initWithJSON:json];
}


@end