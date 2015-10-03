//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Kiwi/KWValue.h>
#import "Source.h"
#import "Subscription.h"
#import "Counter.h"


@implementation Source {
@private
    NSNumber *_sourceId;
    NSString *_name;
    NSString *_description;
    NSString *_icon;
    BOOL _valueAllowed;
    NSString *_value;
    NSString *_valueHint;
    NSArray *_subscriptions;
    NSNumber *_count;
    Counter *_counter;
    BOOL _isLocked;
}

@synthesize sourceId = _sourceId;

@synthesize subscriptions = _subscriptions;
@synthesize name = _name;
@synthesize description = _description;
@synthesize icon = _icon;
@synthesize valueAllowed = _valueAllowed;
@synthesize value = _value;
@synthesize valueHint = _valueHint;
@synthesize counter = _counter;
@synthesize isLocked = _isLocked;

- (id)initWithJSON:(NSDictionary *)json {
    self = [super init];
    _sourceId = json[@"id"];
    _name = json[@"name"];
    _description = json[@"description"];
    _icon = json[@"icon"];
    _value = json[@"value"];
    _valueAllowed = (BOOL) json[@"value_allowed"];
//    _valueHint = json[@"value_hint"];
    _valueHint = @"value_hint";
//    _isLocked = (BOOL) json[@"is_locked"];
    if ([_name isEqualToString:@"Jobs"]) {
        _isLocked = YES;
    } else if ([_name isEqualToString:@"Top Stories"]) {
        _isLocked = YES;
    } else {
        _isLocked = NO;
    }

    _counter = [[Counter alloc] initWithValue:@0];

    NSMutableArray *subs = [[NSMutableArray alloc] init];
    for (NSDictionary *subDict in json[@"subscriptions"]) {
        Subscription *s = [Subscription fromJSON:subDict];

        [s.counter addObserver:self forKeyPath:@"value" options:NSKeyValueObservingOptionNew context:nil];

        s.counter.value = subDict[@"count"];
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

        self.counter.value = (NSNumber *) change[NSKeyValueChangeNewKey];
    }
}

@end