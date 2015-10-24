//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

//#import <objc/runtime.h>
//#import <Kiwi/KWValue.h>
#import <CocoaLumberjack/DDLogMacros.h>
#import "Service.h"
#import "Source.h"
#import "Counter.h"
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
    NSString *_unlockURL;
}

@synthesize serviceId = _serviceId;
@synthesize shortName = _shortName;
@synthesize description = _description;
@synthesize category = _category;
@synthesize sources = _sources;
@synthesize name = _name;
@synthesize icon = _icon;

@synthesize counter = _counter;

@synthesize unlockURL = _unlockURL;

- (id)initWithJSON:(NSDictionary *)json {
    self = [super init];
    _category = [ServiceCategory fromJSON:json[@"category"]];
    _serviceId = (NSNumber *) json[@"id"];
    _shortName = json[@"short_name"];
    _name = json[@"name"];
    _description = json[@"description"];
    _icon = json[@"icon"];
//    _isLocked = (BOOL) json[@"is_locked"];
    if ([_shortName isEqualToString:@"twitter"]) {
        _isLocked = YES;
        _unlockURL = @"https://instagram.com";
    } else if ([_shortName isEqualToString:@"instagram"]) {
        _isLocked = YES;
        _unlockURL = @"https://twitter.com";
    } else {
        _isLocked = NO;
    }

    _counter = [[Counter alloc] initWithValue:@0];

    NSMutableArray *sources = [NSMutableArray array];
    for (NSDictionary *serviceJSON in json[@"sources"]) {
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
        NSNumber *old = @0;
        if (change[NSKeyValueChangeOldKey] != [NSNull null]) {
            old = (NSNumber *) change[NSKeyValueChangeOldKey];
        }
        NSNumber *new = (NSNumber *) change[NSKeyValueChangeNewKey];

        if ([old longValue] == [new longValue]) {
            return;
        }

//        DDLogInfo(@"service|changed from %@ to %@", change[NSKeyValueChangeOldKey], change[NSKeyValueChangeNewKey]);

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