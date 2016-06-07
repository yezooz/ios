// All system constants
//
// Created by Marek Mikuliszyn on 22/08/15.
// Copyright (c) 2015-16 OnlyEpicApps. All rights reserved.
//

#import <Foundation/Foundation.h>


@interface Constants : NSObject

#define LoadMoreWhenLessThan 30

#define Instagram @"instagram"
#define Twitter @"twitter"
#define ProductHunt @"product_hunt"
#define Kickstarter @"kickstarter"
#define HackerNews @"hacker_news"
#define Reddit @"reddit"
#define Tumblr @"tumblr"
#define Facebook @"fb"
#define YouTube @"yt"
#define RSS @"rss"

typedef NS_ENUM(NSInteger, SelectedTab)
{
    SelectedTabUnread,
    SelectedTabGlued
};

typedef NS_ENUM(NSInteger, MediaSize)
{
    MediaSizeSmall,
    MediaSizeMedium,
    MediaSizeLarge,
    MediaSizeUnknown
};

typedef NS_ENUM(NSInteger, SelectedServiceAction)
{
    SelectedServiceActionSubscribe,
    SelectedServiceActionUnsubscribe,
    SelectedServiceActionDisconnect
};

typedef NS_ENUM(NSInteger, SubscriptionListMode)
{
    SubscriptionListModeUnread,
    SubscriptionListModeGlued,
    SubscriptionListModeManage,
    SubscriptionListModeAdd
};

FOUNDATION_EXPORT NSString *const AnalyticsTokenAmplitude;
FOUNDATION_EXPORT NSString *const ApiServer;
FOUNDATION_EXPORT NSString *const ApiVersion;
FOUNDATION_EXPORT NSString *const UserAgent;

// Keys
FOUNDATION_EXPORT NSString *const kCurrentUser;
FOUNDATION_EXPORT NSString *const kUserToken;
FOUNDATION_EXPORT NSString *const kSelectedSource;
FOUNDATION_EXPORT NSString *const kSelectedService;
FOUNDATION_EXPORT NSString *const kSelectedSubscription;
FOUNDATION_EXPORT NSString *const kOnboardingComplete;
FOUNDATION_EXPORT NSString *const kSelectedTopBarOption;
FOUNDATION_EXPORT NSString *const kSelectedSideBarOption;
FOUNDATION_EXPORT NSString *const kReadItemIds;
FOUNDATION_EXPORT NSString *const kSubscriptionListMode;
FOUNDATION_EXPORT NSString *const kNeverHadSubscription;

// Epic Notifications
FOUNDATION_EXPORT NSString *const ENItems;
FOUNDATION_EXPORT NSString *const ENOlderItems;
FOUNDATION_EXPORT NSString *const ENNewerItems;
FOUNDATION_EXPORT NSString *const ENCounters;
FOUNDATION_EXPORT NSString *const ENSubscriptionList;
FOUNDATION_EXPORT NSString *const ENSubscribed;
FOUNDATION_EXPORT NSString *const ENUnsubscribed;
FOUNDATION_EXPORT NSString *const ENReadAllItems;
FOUNDATION_EXPORT NSString *const ENRead;
FOUNDATION_EXPORT NSString *const ENGlued;
FOUNDATION_EXPORT NSString *const ENUnglued;
FOUNDATION_EXPORT NSString *const ENRegisteredDevice;
FOUNDATION_EXPORT NSString *const ENLoggedIn;
FOUNDATION_EXPORT NSString *const ENLogout;
FOUNDATION_EXPORT NSString *const ENRefreshedProfile;
FOUNDATION_EXPORT NSString *const ENPaymentsAcknowledged;
FOUNDATION_EXPORT NSString *const ENFeedback;

// Epic Events
FOUNDATION_EXPORT NSString *const EVAppOpen;
FOUNDATION_EXPORT NSString *const EVAppClose;
FOUNDATION_EXPORT NSString *const EVAppReopen;
FOUNDATION_EXPORT NSString *const EVLogin;
FOUNDATION_EXPORT NSString *const EVGetItems;
FOUNDATION_EXPORT NSString *const EVGetNewerItems;
FOUNDATION_EXPORT NSString *const EVGetOlderItems;
FOUNDATION_EXPORT NSString *const EVReadAll;
FOUNDATION_EXPORT NSString *const EVReadItem;
FOUNDATION_EXPORT NSString *const EVGlueItem;
FOUNDATION_EXPORT NSString *const EVUnglueItem;
FOUNDATION_EXPORT NSString *const EVReachedEndOfStream;
FOUNDATION_EXPORT NSString *const EVOpenLink;
FOUNDATION_EXPORT NSString *const EVOpenImage;
FOUNDATION_EXPORT NSString *const EVOpenVideo;
FOUNDATION_EXPORT NSString *const EVOpenInSystemBrowser;
FOUNDATION_EXPORT NSString *const EVSelectAll;
FOUNDATION_EXPORT NSString *const EVSelectService;
FOUNDATION_EXPORT NSString *const EVSelectSubscription;
FOUNDATION_EXPORT NSString *const EVSearchUser;
FOUNDATION_EXPORT NSString *const EVSearchTag;
FOUNDATION_EXPORT NSString *const EVSearchService;
FOUNDATION_EXPORT NSString *const EVSearch;
FOUNDATION_EXPORT NSString *const EVSubscribe;
FOUNDATION_EXPORT NSString *const EVUnsubscribe;
FOUNDATION_EXPORT NSString *const EVPurchase;
FOUNDATION_EXPORT NSString *const EVPurchaseCancel;
FOUNDATION_EXPORT NSString *const EVPurchaseRestore;
FOUNDATION_EXPORT NSString *const EVPurchaseOpen;
FOUNDATION_EXPORT NSString *const EVPurchaseStart;
FOUNDATION_EXPORT NSString *const EVPurchaseAcknowledged;
FOUNDATION_EXPORT NSString *const EVPurchasesAcknowledged;
FOUNDATION_EXPORT NSString *const EVFeedback;

@end