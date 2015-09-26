//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Kiwi/KWValue.h>
#import "Source.h"
#import "Subscription.h"
#import "Counter.h"
#import "DDLogMacros.h"
#import "Settings.h"


@implementation Source {
@private
    NSNumber *_sourceId;
    NSString *_serviceName;
    NSString *_name;
    NSString *_description;
    NSString *_icon;
    BOOL _valueAllowed;
    NSString *_value;
    NSArray *_subscriptions;
    NSNumber *_count;
    Counter *_counter;
}

@synthesize sourceId = _sourceId;

@synthesize serviceName = _serviceName;
@synthesize subscriptions = _subscriptions;
@synthesize name = _name;
@synthesize description = _description;
@synthesize icon = _icon;
@synthesize valueAllowed = _valueAllowed;
@synthesize value = _value;

@synthesize counter = _counter;

- (id)initWithJSON:(NSDictionary *)json {
    self = [super init];
    _sourceId = [json objectForKey:@"id"];
    _serviceName = [json objectForKey:@"service_name"];
    _name = [json objectForKey:@"name"];
    _description = [json objectForKey:@"description"];
    _icon = [json objectForKey:@"icon"];
    _value = [json objectForKey:@"value"];
    _valueAllowed = (BOOL) [json objectForKey:@"value_allowed"];

    _counter = [[Counter alloc] initWithValue:[NSNumber numberWithInt:0]];

    NSMutableArray *subs = [[NSMutableArray alloc] init];
    for (NSDictionary *subDict in [json objectForKey:@"subscriptions"]) {
        Subscription *s = [Subscription fromJSON:subDict];

        [s.counter addObserver:self forKeyPath:@"value" options:NSKeyValueObservingOptionNew context:nil];

        s.counter.value = [subDict objectForKey:@"count"];
        [subs addObject:s];
    }
    _subscriptions = subs;

    return self;
}

+ (Source *)fromJSON:(NSDictionary *)json {
    return [[Source alloc] initWithJSON:json];
}

- (void)observeValueForKeyPath:(NSString *)keyPath
                      ofObject:(id)object
                        change:(NSDictionary *)change
                       context:(void *)context {
    if ([keyPath isEqualToString:@"value"]) {
//        DDLogInfo(@"source|changed to %@", change[NSKeyValueChangeNewKey]);

        self.counter.value = (NSNumber *)change[NSKeyValueChangeNewKey];
    }
}

@end