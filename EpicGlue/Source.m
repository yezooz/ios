//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Kiwi/KWValue.h>
#import "Source.h"
#import "SubscriptionList.h"
#import "Subscription.h"


@implementation Source {
@private
    NSInteger *_sourceId;
    NSString *_serviceName;
    NSString *_name;
    NSString *_description;
    NSString *_icon;
    BOOL _filterAllowed;
    NSString *_filter;
    BOOL _valueAllowed;
    NSString *_value;
    NSArray *_subscriptions;
}

@synthesize sourceId = _sourceId;

- (id)initWithJSON:(NSDictionary *)json {
    self = [super init];
    _sourceId = [[json objectForKey:@"id"] integerValue];
    _serviceName = [json objectForKey:@"service_name"];
    _name = [json objectForKey:@"name"];
    _description = [json objectForKey:@"description"];
    _icon = [json objectForKey:@"icon"];
    _filterAllowed = (BOOL) [json objectForKey:@"filter_allowed"];
    _filter = [json objectForKey:@"filter"];
    _value = [json objectForKey:@"value"];
    _valueAllowed = (BOOL) [json objectForKey:@"value_allowed"];

    NSMutableArray *subs = [[NSMutableArray alloc] init];
    for (NSDictionary *sub in [json objectForKey:@"subscriptions"]) {
        [subs addObject:[Subscription fromJSON:sub]];
    }
    _subscriptions = subs;

    return self;
}

+ (Source *)fromJSON:(NSDictionary *)json {
    return [[Source alloc] initWithJSON:json];
}


@end