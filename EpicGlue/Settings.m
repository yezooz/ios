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
NSString *const AnalyticsTokenAmplitude = @"ae40177224be872b49cd30a3736f28f5";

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

NSString *const EventAppOpen = @"App Open";
NSString *const EventAppClose = @"App Close";
NSString *const EventAppReopen = @"App Reopen";
NSString *const EventAPISuccess = @"API Success";
NSString *const EventAPIFail = @"API Fail";
NSString *const EventGetItems = @"Get Items";
NSString *const EventGetNewerItems = @"Get Newer Items";
NSString *const EventGetOlderItems = @"Get Older Items";
NSString *const EventReadAll = @"Read All";
NSString *const EventReadItem = @"Read Item";
NSString *const EventSelectAll = @"Select All";
NSString *const EventSelectService = @"Select Service";
NSString *const EventSelectSubscription = @"Select Subscription";
NSString *const EventSearchUser = @"Search By User";
NSString *const EventSearchTag = @"Search By Tag";
NSString *const EventSearchService = @"Search Service";
NSString *const EventSearch = @"Search";
NSString *const EventSubscribe = @"Subscribe";
NSString *const EventUnsubscribe = @"Unsubscribe";
NSString *const EventPurchase = @"Purchase";
NSString *const EventPurchaseCancel = @"Purchase Cancel";
NSString *const EventPurchaseOpen = @"Purchase Open";
NSString *const EventReachedEndOfStream = @"Reached End Of Stream";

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