//
// Created by Marek Mikuliszyn on 21/08/15.
// Copyright (c) 2015-16 OnlyEpicApps. All rights reserved.
//

#import <CocoaLumberjack/DDLogMacros.h>
#import "Amplitude.h"
#import "Settings.h"
#import "Analytics.h"


@implementation Analytics {

}

+ (instancetype)instance {
    static Analytics *_instance = nil;
    static dispatch_once_t once;

    dispatch_once(&once, ^{
        _instance = [[self alloc] init];
    });

    return _instance;
}

+ (void)event:(NSString *)event {
    DDLogInfo(@"Event: %@", event);
    [[Amplitude instance] logEvent:event];
}

+ (void)event:(NSString *)event withProperties:(NSDictionary *)properties {
    DDLogInfo(@"Event: %@ (%@)", event, properties);
    [[Amplitude instance] logEvent:event withEventProperties:properties];
}

+ (void)addEventSuperProperties:(NSDictionary *)superProperties {

}

+ (void)startTimingEvent:(NSString *)event {

}

+ (void)finishTimingEvent:(NSString *)event {

}

+ (void)error:(NSError *)error {

}

+ (void)error:(NSError *)error withMessage:(NSString *)message {

}

+ (void)identifyUserWithID:(NSString *)userID andEmailAddress:(NSString *)email {

}

+ (void)setUserProperty:(NSString *)property toValue:(NSString *)value {

}

+ (void)incrementUserProperty:(NSString *)counterName byInt:(int)amount {

}

@end