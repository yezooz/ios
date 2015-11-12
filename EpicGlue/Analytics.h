// Single class to send counters and events to various services.
// Currently supports Amplitude and Papertrail (via log)
//
// Created by Marek Mikuliszyn on 21/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>


@interface Analytics : NSObject
+ (Analytics *) instance;

// Submit user events
+ (void) event:(NSString *)event;

+ (void) event:(NSString *)event withProperties:(NSDictionary *)properties;

// Add extra properties to get sent along with every event
+ (void) addEventSuperProperties:(NSDictionary *)superProperties;

// Let ARAnalytics deal with the timing of an event
+ (void) startTimingEvent:(NSString *)event;

+ (void) finishTimingEvent:(NSString *)event;

// Submit errors to providers
+ (void) error:(NSError *)error;

+ (void) error:(NSError *)error withMessage:(NSString *)message;

// Set a per user property
+ (void) identifyUserWithID:(NSString *)userID andEmailAddress:(NSString *)email;

+ (void) setUserProperty:(NSString *)property toValue:(NSString *)value;

+ (void) incrementUserProperty:(NSString *)counterName byInt:(int)amount;

@end