//
// Created by Marek Mikuliszyn on 10/07/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>

@class UIColor;

FOUNDATION_EXPORT NSString *const ApiServer;

FOUNDATION_EXPORT NSString *const Instagram;
FOUNDATION_EXPORT NSString *const Twitter;
FOUNDATION_EXPORT NSString *const ProductHunt;
FOUNDATION_EXPORT NSString *const Kickstarter;
FOUNDATION_EXPORT NSString *const HackerNews;

FOUNDATION_EXPORT NSString *const NewItemsNotification;
FOUNDATION_EXPORT NSString *const NewerItemsAvailableNotification;
FOUNDATION_EXPORT NSString *const OlderItemsAvailableNotification;
FOUNDATION_EXPORT NSString *const ShredItemNotification;
FOUNDATION_EXPORT NSString *const PinItemNotification;
FOUNDATION_EXPORT NSString *const SubscriptionsProcessedNotification;
FOUNDATION_EXPORT NSString *const ServicesProcessedNotification;

FOUNDATION_EXPORT NSString *const CurrentSubscriptionStateKey;
FOUNDATION_EXPORT NSString *const CurrentServiceStateKey;
FOUNDATION_EXPORT NSString *const PreviousFeedStateKey;

@interface Settings : NSObject

+ (UIColor *)colorForServiceName:(NSString *)name;

@end