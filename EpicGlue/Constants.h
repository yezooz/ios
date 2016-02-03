// All system constants
//
// Created by Marek Mikuliszyn on 22/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>


@interface Constants : NSObject

#if DEBUG
#define ApiServer = @"http://192.168.1.103:7000";
#define AnalyticsTokenAmplitude = @"ae40177224be872b49cd30a3736f28f5";
#define UserAgent = @"Epic Glue App [DEV]";
#else
#define ApiServer = @"http://api.epicglue.com";
#define AnalyticsTokenAmplitude = @"ae40177224be872b49cd30a3736f28f5";
#define UserAgent = @"Epic Glue App";
#endif

#define ApiVersion = @"v1";

#define LoadMoreWhenLessThan 30

#define Instagram @"instagram"
#define Twitter @"twitter"
#define ProductHunt @"product_hunt"
#define Kickstarter @"kickstarter"
#define HackerNews @"hacker_news"
#define Reddit @"reddit"

typedef NS_ENUM(NSInteger, SelectedTab)
{
    Unread,
    Glued
};

typedef NS_ENUM(NSInteger, ImageSize)
{
    Small,
    Medium,
    Large
};

typedef NS_ENUM(NSInteger, VideoSize)
{
    Small,
    Medium,
    Large
};

// FIGURE OUT HOW TO USE IT?
/*
 Create abstraction class on top of NSNotificationCenter ?
 That would let me use NotificationName type

 Maybe even something cooler than that!
*/
typedef NS_ENUM(NSInteger, NotificationName)
{
    ReloadItemsRequest,
    ReloadItemsSuccess,
    ReloadItemsFailure
    // ... etc
};



// Epic Notifications
// *Request takes XRequest object
// *(Success|Failure) returns XResponse object
FOUNDATION_EXPORT NSString *const ENReloadItemsRequest;
FOUNDATION_EXPORT NSString *const ENReloadItemsSuccess;
FOUNDATION_EXPORT NSString *const ENReloadItemsFailure;
FOUNDATION_EXPORT NSString *const ENOlderItemsRequest;
FOUNDATION_EXPORT NSString *const ENOlderItemsSuccess;
FOUNDATION_EXPORT NSString *const ENOlderItemsFailure;
FOUNDATION_EXPORT NSString *const ENNewerItemsRequest;
FOUNDATION_EXPORT NSString *const ENNewerItemsSuccess;
FOUNDATION_EXPORT NSString *const ENNewerItemsFailure;
FOUNDATION_EXPORT NSString *const ENCountersRequest;
FOUNDATION_EXPORT NSString *const ENCountersSuccess;
FOUNDATION_EXPORT NSString *const ENCountersFailure;
FOUNDATION_EXPORT NSString *const ENReloadSubscriptionLists;
FOUNDATION_EXPORT NSString *const ENSubscriptionsListRequest;
FOUNDATION_EXPORT NSString *const ENSubscriptionsListSuccess;
FOUNDATION_EXPORT NSString *const ENSubscriptionsListFailure;
FOUNDATION_EXPORT NSString *const ENSubscribeRequest;
FOUNDATION_EXPORT NSString *const ENSubscribeSuccess;
FOUNDATION_EXPORT NSString *const ENSubscribeFailure;
FOUNDATION_EXPORT NSString *const ENUnsubscribeRequest;
FOUNDATION_EXPORT NSString *const ENUnsubscribeSuccess;
FOUNDATION_EXPORT NSString *const ENUnsubscribeFailure;
FOUNDATION_EXPORT NSString *const ENReadAllItemsRequest;
FOUNDATION_EXPORT NSString *const ENReadAllItemseSuccess;
FOUNDATION_EXPORT NSString *const ENReadAllItemsFailure;
FOUNDATION_EXPORT NSString *const ENReadItemsRequest;
FOUNDATION_EXPORT NSString *const ENReadItemseSuccess;
FOUNDATION_EXPORT NSString *const ENReadItemsFailure;
FOUNDATION_EXPORT NSString *const ENPinItemsRequest;
FOUNDATION_EXPORT NSString *const ENPinItemsSuccess;
FOUNDATION_EXPORT NSString *const ENPinItemsFailure;
FOUNDATION_EXPORT NSString *const ENUnpinItemsRequest;
FOUNDATION_EXPORT NSString *const ENUnpinItemsSuccess;
FOUNDATION_EXPORT NSString *const ENUnpinItemsFailure;
FOUNDATION_EXPORT NSString *const ENSearchItemsRequest;
FOUNDATION_EXPORT NSString *const ENSearchItemsSuccess;
FOUNDATION_EXPORT NSString *const ENSearchItemsFailure;
FOUNDATION_EXPORT NSString *const ENLikeItemsRequest;
FOUNDATION_EXPORT NSString *const ENLikeItemsSuccess;
FOUNDATION_EXPORT NSString *const ENLikeItemsFailure;

FOUNDATION_EXPORT NSString *const ENRegisterByEmailRequest;
FOUNDATION_EXPORT NSString *const ENRegisterByEmailSuccess;
FOUNDATION_EXPORT NSString *const ENRegisterByEmailFailure;
FOUNDATION_EXPORT NSString *const ENRegisterByFacebookRequest;
FOUNDATION_EXPORT NSString *const ENRegisterByFacebookSuccess;
FOUNDATION_EXPORT NSString *const ENRegisterByFacebookFailure;
FOUNDATION_EXPORT NSString *const ENRegisterByTwitterRequest;
FOUNDATION_EXPORT NSString *const ENRegisterByTwitterSuccess;
FOUNDATION_EXPORT NSString *const ENRegisterByTwitterFailure;
FOUNDATION_EXPORT NSString *const ENRegisterByInstagramRequest;
FOUNDATION_EXPORT NSString *const ENRegisterByInstagramSuccess;
FOUNDATION_EXPORT NSString *const ENRegisterByInstagramFailure;
FOUNDATION_EXPORT NSString *const ENLoginByEmailRequest;
FOUNDATION_EXPORT NSString *const ENLoginByEmailSuccess;
FOUNDATION_EXPORT NSString *const ENLoginByEmailFailure;
FOUNDATION_EXPORT NSString *const ENLogout;
FOUNDATION_EXPORT NSString *const ENRefreshProfileRequest;
FOUNDATION_EXPORT NSString *const ENRefreshProfileSuccess;
FOUNDATION_EXPORT NSString *const ENRefreshProfileFailure;
FOUNDATION_EXPORT NSString *const ENRefreshProfileDone;

FOUNDATION_EXPORT NSString *const NewItemsNotification;
FOUNDATION_EXPORT NSString *const NewerItemsAvailableNotification;
FOUNDATION_EXPORT NSString *const OlderItemsAvailableNotification;
FOUNDATION_EXPORT NSString *const ShredItemNotification;
FOUNDATION_EXPORT NSString *const PinItemNotification;
FOUNDATION_EXPORT NSString *const SubscriptionsProcessedNotification;
FOUNDATION_EXPORT NSString *const ServicesProcessedNotification;
FOUNDATION_EXPORT NSString *const CountersUpdatedNotification;

FOUNDATION_EXPORT NSString *const EVItemOpenLink;
FOUNDATION_EXPORT NSString *const EVItemOpenNativeLink;
FOUNDATION_EXPORT NSString *const EVItemShare;
FOUNDATION_EXPORT NSString *const EVItemUsernameTap;
FOUNDATION_EXPORT NSString *const EVItemMentionTap;
FOUNDATION_EXPORT NSString *const EVItemHashtagTap;
FOUNDATION_EXPORT NSString *const EVItemLikeTap;
FOUNDATION_EXPORT NSString *const EVItemCommentTap;

FOUNDATION_EXPORT NSString *const EVAppOpen;
FOUNDATION_EXPORT NSString *const EVAppOpenAnonymous;
FOUNDATION_EXPORT NSString *const EVAppClose;
FOUNDATION_EXPORT NSString *const EVAppCloseAnonymous;
FOUNDATION_EXPORT NSString *const EVAppReopen;
FOUNDATION_EXPORT NSString *const EVRegisterByEmail;
FOUNDATION_EXPORT NSString *const EVRegisterByFacebook;
FOUNDATION_EXPORT NSString *const EVRegisterByTwitter;
FOUNDATION_EXPORT NSString *const EVLogin;
FOUNDATION_EXPORT NSString *const EVAPISuccess;
FOUNDATION_EXPORT NSString *const EVAPIFail;
FOUNDATION_EXPORT NSString *const EVGetItems;
FOUNDATION_EXPORT NSString *const EVGetNewerItems;
FOUNDATION_EXPORT NSString *const EVGetOlderItems;
FOUNDATION_EXPORT NSString *const EVReadAll;
FOUNDATION_EXPORT NSString *const EVReadItem;
FOUNDATION_EXPORT NSString *const EVPinItem;
FOUNDATION_EXPORT NSString *const EVUnpinItem;
FOUNDATION_EXPORT NSString *const EVOpenLink;
FOUNDATION_EXPORT NSString *const EVOpenImage;
FOUNDATION_EXPORT NSString *const EVOpenVideo;
FOUNDATION_EXPORT NSString *const EVOpenInSystemBrowser;
FOUNDATION_EXPORT NSString *const EVOpenInExternalApp;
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
FOUNDATION_EXPORT NSString *const EVPurchaseOpen;
FOUNDATION_EXPORT NSString *const EVReachedEndOfStream;

FOUNDATION_EXPORT NSString *const EGCurrentUser;
FOUNDATION_EXPORT NSString *const EGUserToken;
FOUNDATION_EXPORT NSString *const EGSelectedSource;
FOUNDATION_EXPORT NSString *const EGSelectedService;
FOUNDATION_EXPORT NSString *const EGSelectedSubscription;
FOUNDATION_EXPORT NSString *const EGOnboardingComplete;
FOUNDATION_EXPORT NSString *const EGSelectedTopBarOption;
FOUNDATION_EXPORT NSString *const EGSelectedSideBarOption;
FOUNDATION_EXPORT NSString *const EGReadItemIds;

@end