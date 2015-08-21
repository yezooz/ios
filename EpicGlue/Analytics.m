//
// Created by Marek Mikuliszyn on 21/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "Settings.h"
#import <FlurrySDK/Flurry.h>
#import <CocoaLumberjack/DDLegacyMacros.h>
#import <CocoaLumberjack/DDLog.h>
#import "Analytics.h"


@implementation Analytics {

}

+ (Analytics *)instance {
    static Analytics *_instance = nil;

    @synchronized (self) {
        if (_instance == nil) {
            _instance = [[self alloc] init];
        }
    }

    return _instance;
}

+ (void)event:(NSString *)event {
    [Flurry logEvent:event];
    DDLogInfo(@"%@", event);
}

+ (void)event:(NSString *)event withProperties:(NSDictionary *)properties {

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