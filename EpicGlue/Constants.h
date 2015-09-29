// All system constants
//
// Created by Marek Mikuliszyn on 22/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>


@interface Constants : NSObject

FOUNDATION_EXPORT NSString *const ApiServer;
FOUNDATION_EXPORT NSString *const ApiVersion;
FOUNDATION_EXPORT NSString *const AnalyticsTokenAmplitude;
FOUNDATION_EXPORT NSString *const UserAgent;

FOUNDATION_EXPORT int const LoadMoreWhenLessThan;

FOUNDATION_EXPORT NSString *const Instagram;
FOUNDATION_EXPORT NSString *const Twitter;
FOUNDATION_EXPORT NSString *const ProductHunt;
FOUNDATION_EXPORT NSString *const Kickstarter;
FOUNDATION_EXPORT NSString *const HackerNews;
FOUNDATION_EXPORT NSString *const Reddit;

// Epic Notifications
// *Request takes XRequest object
// *(Success|Failure) returns XResponse object
FOUNDATION_EXPORT NSString *const ENReloadItemsRequest;
FOUNDATION_EXPORT NSString *const ENReloadItemsSuccess;
FOUNDATION_EXPORT NSString *const ENReloadtemsFailure;
FOUNDATION_EXPORT NSString *const ENOlderItemsRequest;
FOUNDATION_EXPORT NSString *const ENOlderItemsSuccess;
FOUNDATION_EXPORT NSString *const ENOlderItemsFailure;
FOUNDATION_EXPORT NSString *const ENNewerItemsRequest;
FOUNDATION_EXPORT NSString *const ENNewerItemsSuccess;
FOUNDATION_EXPORT NSString *const ENNewerItemsFailure;
FOUNDATION_EXPORT NSString *const ENCountersRequest;
FOUNDATION_EXPORT NSString *const ENCountersSuccess;
FOUNDATION_EXPORT NSString *const ENCountersFailure;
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
FOUNDATION_EXPORT NSString *const ENPinItemseSuccess;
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

FOUNDATION_EXPORT NSString *const ENItemOpenLink;
FOUNDATION_EXPORT NSString *const ENItemOpenNativeLink;
FOUNDATION_EXPORT NSString *const ENItemShare;
FOUNDATION_EXPORT NSString *const ENItemUsernameTap;
FOUNDATION_EXPORT NSString *const ENItemMentionTap;
FOUNDATION_EXPORT NSString *const ENItemHashtagTap;
FOUNDATION_EXPORT NSString *const ENItemLikeTap;
FOUNDATION_EXPORT NSString *const ENItemCommentTap;

FOUNDATION_EXPORT NSString *const CurrentSubscriptionStateKey;
FOUNDATION_EXPORT NSString *const CurrentServiceStateKey;
FOUNDATION_EXPORT NSString *const PreviousFeedStateKey;

FOUNDATION_EXPORT NSString *const EventAppOpen;
FOUNDATION_EXPORT NSString *const EventAppClose;
FOUNDATION_EXPORT NSString *const EventAppReopen;
FOUNDATION_EXPORT NSString *const EventRegisterByEmail;
FOUNDATION_EXPORT NSString *const EventRegisterByFacebook;
FOUNDATION_EXPORT NSString *const EventRegisterByTwitter;
FOUNDATION_EXPORT NSString *const EventLogin;
FOUNDATION_EXPORT NSString *const EventAPISuccess;
FOUNDATION_EXPORT NSString *const EventAPIFail;
FOUNDATION_EXPORT NSString *const EventGetItems;
FOUNDATION_EXPORT NSString *const EventGetNewerItems;
FOUNDATION_EXPORT NSString *const EventGetOlderItems;
FOUNDATION_EXPORT NSString *const EventReadAll;
FOUNDATION_EXPORT NSString *const EventReadItem;
FOUNDATION_EXPORT NSString *const EventPinItem;
FOUNDATION_EXPORT NSString *const EventUnpinItem;
FOUNDATION_EXPORT NSString *const EventOpenLink;
FOUNDATION_EXPORT NSString *const EventOpenImage;
FOUNDATION_EXPORT NSString *const EventOpenVideo;
FOUNDATION_EXPORT NSString *const EventOpenInSystemBrowser;
FOUNDATION_EXPORT NSString *const EventOpenInExternalApp;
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

FOUNDATION_EXPORT NSString *const SizeNameLarge;
FOUNDATION_EXPORT NSString *const SizeNameMedium;
FOUNDATION_EXPORT NSString *const SizeNameSmall;

FOUNDATION_EXPORT NSString *const TabUnread;
FOUNDATION_EXPORT NSString *const TabPin;
FOUNDATION_EXPORT NSString *const TabSearch;

@end