//
// Created by Marek Mikuliszyn on 10/07/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>

@class UIColor;

extern int ddLogLevel;

FOUNDATION_EXPORT NSString *const ApiServer;
FOUNDATION_EXPORT NSString *const AnalyticsTokenMixpanel;
FOUNDATION_EXPORT NSString *const AnalyticsTokenGoogleAnalytics;
FOUNDATION_EXPORT NSString *const AnalyticsTokenFlurry;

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

FOUNDATION_EXPORT NSString *const EventAppOpen;
FOUNDATION_EXPORT NSString *const EventAppClose;
FOUNDATION_EXPORT NSString *const EventAppReopen;
FOUNDATION_EXPORT NSString *const EventAPISuccess;
FOUNDATION_EXPORT NSString *const EventAPIFail;
FOUNDATION_EXPORT NSString *const EventGetItems;
FOUNDATION_EXPORT NSString *const EventGetNewerItems;
FOUNDATION_EXPORT NSString *const EventGetOlderItems;
FOUNDATION_EXPORT NSString *const EventReadAll;
FOUNDATION_EXPORT NSString *const EventReadItem;
FOUNDATION_EXPORT NSString *const EventSelectAll;
FOUNDATION_EXPORT NSString *const EventSelectService;
FOUNDATION_EXPORT NSString *const EventSelectSubscription;
FOUNDATION_EXPORT NSString *const EventSearchUser;
FOUNDATION_EXPORT NSString *const EventSearchTag;
FOUNDATION_EXPORT NSString *const EventSearchService;
FOUNDATION_EXPORT NSString *const EventSearch;
FOUNDATION_EXPORT NSString *const EventSubscribe;
FOUNDATION_EXPORT NSString *const EventUnsubscribe;
FOUNDATION_EXPORT NSString *const EventPurchase;
FOUNDATION_EXPORT NSString *const EventPurchaseCancel;
FOUNDATION_EXPORT NSString *const EventPurchaseOpen;
FOUNDATION_EXPORT NSString *const EventReachedEndOfStream;

@interface Settings : NSObject

+ (UIColor *)colorForServiceName:(NSString *)name;

@end