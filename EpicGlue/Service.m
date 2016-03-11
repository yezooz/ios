//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015-16 OnlyEpicApps. All rights reserved.
//

//#import <objc/runtime.h>
//#import <Kiwi/KWValue.h>
#import <CocoaLumberjack/DDLogMacros.h>
#import "Service.h"
#import "Source.h"
#import "Counter.h"


@implementation Service {

}

- (instancetype)initWithJSON:(NSDictionary *)json {
    self = [super init];
    _category = [ServiceCategory fromJSON:json[@"category"]];
    _serviceId = (NSNumber *) json[@"id"];
    _shortName = json[@"short_name"];
    _name = json[@"name"];
    _serviceDescription = json[@"description"];
    _icon = json[@"icon"];
    _isLocked = [json[@"is_locked"] boolValue];
    _unlockURL = json[@"unlock_url"];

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