//
// Created by Marek Mikuliszyn on 10/07/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <UIKit/UIKit.h>
#import <CocoaLumberjack/DDLogMacros.h>
#import <CocoaLumberjack/DDLegacyMacros.h>
#import "Settings.h"

int ddLogLevel =
#ifdef DEBUG
    LOG_LEVEL_VERBOSE;
#else
    LOG_LEVEL_ERROR;
#endif

NSString *const ApiServer = @"http://46.4.68.112:7000";
NSString *const AnalyticsTokenMixpanel = @"3fad30395c2d6fcf093a1f4e74800f6e";
NSString *const AnalyticsTokenGoogleAnalytics = @"UA-317705-29";
NSString *const AnalyticsTokenFlurry = @"6XZBHW5Z5K6DTBT4YRFW";

NSString *const Instagram = @"instagram";
NSString *const Twitter = @"twitter";
NSString *const ProductHunt = @"product_hunt";
NSString *const Kickstarter = @"kickstarter";
NSString *const HackerNews = @"hacker_news";

NSString *const NewItemsNotification = @"NewItemsNotification";
NSString *const NewerItemsAvailableNotification = @"NewerItemsAvailableNotification";
NSString *const OlderItemsAvailableNotification = @"OlderItemsAvailableNotification";
NSString *const ShredItemNotification = @"ShredItemNotification";
NSString *const PinItemNotification = @"PinItemNotification";
NSString *const SubscriptionsProcessedNotification = @"SubscriptionsProcessedNotification";
NSString *const ServicesProcessedNotification = @"ServicesProcessedNotification";

NSString *const CurrentSubscriptionStateKey = @"CurrentSubscriptionStateKey";
NSString *const CurrentServiceStateKey = @"CurrentServiceState";
NSString *const PreviousFeedStateKey = @"PreviousFeedStateKey";

NSString *const EventAppOpen = @"EventAppOpen";
NSString *const EventAppClose = @"EventAppClose";
NSString *const EventAppReopen = @"EventAppReopen";
NSString *const EventAPISuccess = @"EventAPISuccess";
NSString *const EventAPIFail = @"EventAPIFail";
NSString *const EventGetItems = @"EventGetItems";
NSString *const EventGetNewerItems = @"EventGetNewerItems";
NSString *const EventGetOlderItems = @"EventGetOlderItems";
NSString *const EventReadAll = @"EventReadAll";
NSString *const EventReadItem = @"EventReadItem";
NSString *const EventSelectAll = @"EventSelectAll";
NSString *const EventSelectService = @"EventSelectService";
NSString *const EventSelectSubscription = @"EventSelectSubscription";
NSString *const EventSearchUser = @"EventSearchUser";
NSString *const EventSearchTag = @"EventSearchTag";
NSString *const EventSearchService = @"EventSearchService";
NSString *const EventSearch = @"EventSearch";
NSString *const EventSubscribe = @"EventSubscribe";
NSString *const EventUnsubscribe = @"EventUnsubscribe";
NSString *const EventPurchase = @"EventPurchase";
NSString *const EventPurchaseCancel = @"EventPurchaseCancel";
NSString *const EventPurchaseOpen = @"EventPurchaseOpen";
NSString *const EventReachedEndOfStream = @"EventReachedEndOfStream";

@implementation Settings {

}
+ (UIColor *)colorForServiceName:(NSString *)name {
    if ([name isEqualToString:HackerNews]) {
        return [UIColor colorWithRed:(246.0 / 255.0) green:(132.0 / 255.0) blue:(35.0 / 255.0) alpha:1.0];
    }
    else if ([name isEqualToString:Twitter]) {
        return [UIColor colorWithRed:(42.0 / 255.0) green:(169.0 / 255.0) blue:(224.0 / 255.0) alpha:1.0];
    }
    else if ([name isEqualToString:Instagram]) {
        return [UIColor colorWithRed:(97.0 / 255.0) green:(48.0 / 255.0) blue:(35.0 / 255.0) alpha:1.0];
    }
    else if ([name isEqualToString:ProductHunt]) {
        return [UIColor colorWithRed:(214.0 / 255.0) green:(87.0 / 255.0) blue:(61.0 / 255.0) alpha:1.0];
    }
    else if ([name isEqualToString:Kickstarter]) {
        return [UIColor colorWithRed:(123.0 / 255.0) green:(194.0 / 255.0) blue:(66.0 / 255.0) alpha:1.0];
    }

    return [UIColor whiteColor];
}

@end