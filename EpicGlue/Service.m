//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <objc/runtime.h>
#import <Kiwi/KWValue.h>
#import "Service.h"
#import "Source.h"
#import "SubscriptionList.h"
#import "Counter.h"
#import "DDLogMacros.h"
#import "Settings.h"


@implementation Service {

@private
    NSNumber *_serviceId;
    ServiceCategory *_category;
    NSArray *_sources;
    NSString *_shortName;
    NSString *_name;
    NSString *_description;
    NSString *_icon;
    Counter *_counter;
}

@synthesize serviceId = _serviceId;
@synthesize shortName = _shortName;
@synthesize description = _description;
@synthesize category = _category;
@synthesize sources = _sources;
@synthesize name = _name;
@synthesize icon = _icon;

@synthesize counter = _counter;

- (id)initWithJSON:(NSDictionary *)json {
    self = [super init];
    _category = [ServiceCategory fromJSON:[json objectForKey:@"category"]];
    _serviceId = (NSNumber *)[json objectForKey:@"id"];
    _shortName = [json objectForKey:@"short_name"];
    _name = [json objectForKey:@"name"];
    _description = [json objectForKey:@"description"];
    _icon = [json objectForKey:@"icon"];

    _counter = [[Counter alloc] initWithValue:[NSNumber numberWithInt:0]];

    NSMutableArray *sources = [NSMutableArray array];
    for (NSDictionary *serviceJSON in [json objectForKey:@"sources"]) {
        Source *source = [Source fromJSON:serviceJSON];
        [source.counter addObserver:self forKeyPath:@"value" options:NSKeyValueObservingOptionNew | NSKeyValueObservingOptionOld context:nil];

        [sources addObject:source];
    }
    _sources = sources;

    return self;
}

+ (Service *)fromJSON:(NSDictionary *)json {
    return [[Service alloc] initWithJSON:json];
}

- (void)observeValueForKeyPath:(NSString *)keyPath
                      ofObject:(id)object
                        change:(NSDictionary *)change
                       context:(void *)context {
    if ([keyPath isEqualToString:@"value"]) {
        DDLogInfo(@"service|changed from %@ to %@", change[NSKeyValueChangeOldKey], change[NSKeyValueChangeNewKey]);

        NSNumber *old = [NSNumber numberWithInt:0];
        if (change[NSKeyValueChangeOldKey] != [NSNull null]) {
            old = (NSNumber *)change[NSKeyValueChangeOldKey];
        }
        NSNumber *new = (NSNumber *)change[NSKeyValueChangeNewKey];

        if ([old longValue] == [new longValue]) {
            return;
        }

        if ([self.counter.value longValue] == 0) {
//            DDLogInfo(@"%@.value = %ld", self.shortName, [new longValue]);
            self.counter.value = @([new longValue]);
        } else {
//            DDLogInfo(@"%@.value = %ld + (%ld - %ld)", self.shortName, [self.counter.value longValue], [new longValue], [old longValue]);
            self.counter.value = @([self.counter.value longValue] + ([new longValue] - [old longValue]));
        }
    }
}

@end