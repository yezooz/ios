//
// Created by Marek Mikuliszyn on 22/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "Constants.h"

//NSString *const ApiServer = @"http://api.epicglue.com";
NSString *const ApiVersion = @"v1";
NSString *const ApiServer = @"http://192.168.1.103:7000";
NSString *const AnalyticsTokenAmplitude = @"ae40177224be872b49cd30a3736f28f5";
NSString *const UserAgent = @"Epic Glue App";

int const LoadMoreWhenLessThan = 30;

NSString *const Instagram = @"instagram";
NSString *const Twitter = @"twitter";
NSString *const ProductHunt = @"product_hunt";
NSString *const Kickstarter = @"kickstarter";
NSString *const HackerNews = @"hacker_news";
NSString *const Reddit = @"reddit";

NSString *const CurrentSubscriptionStateKey = @"CurrentSubscriptionStateKey";
NSString *const CurrentServiceStateKey = @"CurrentServiceState";
NSString *const PreviousFeedStateKey = @"PreviousFeedStateKey";

NSString *const NewItemsNotification = @"NewItemsNotification";
NSString *const NewerItemsAvailableNotification = @"NewerItemsAvailableNotification";
NSString *const OlderItemsAvailableNotification = @"OlderItemsAvailableNotification";
NSString *const ShredItemNotification = @"ShredItemNotification";
NSString *const PinItemNotification = @"PinItemNotification";
NSString *const SubscriptionsProcessedNotification = @"SubscriptionsProcessedNotification";
NSString *const ServicesProcessedNotification = @"ServicesProcessedNotification";
NSString *const CountersUpdatedNotification = @"CountersUpdatedNotification";

// Epic Event
NSString *const EVAppOpen = @"App Open";
NSString *const EVAppOpenAnonymous = @"App Open Anonymous";
NSString *const EVAppClose = @"App Close";
NSString *const EVAppCloseAnonymous = @"App Close Anonymous";
NSString *const EVAppReopen = @"App Reopen";
NSString *const EVRegisterByEmail = @"Register Email";
NSString *const EVRegisterByFacebook = @"Register Facebook";
NSString *const EVRegisterByTwitter = @"Register Twitter";
NSString *const EVLogin = @"Login";
NSString *const EVAPISuccess = @"API Success";
NSString *const EVAPIFail = @"API Fail";
NSString *const EVGetItems = @"Get Items";
NSString *const EVGetNewerItems = @"Get Newer Items";
NSString *const EVGetOlderItems = @"Get Older Items";
NSString *const EVReadAll = @"Read All";
NSString *const EVReadItem = @"Read Item";
NSString *const EVPinItem = @"Pin Item";
NSString *const EVUnpinItem = @"Unpin Item";
NSString *const EVOpenLink = @"Open Link";
NSString *const EVOpenImage = @"Open Image";
NSString *const EVOpenVideo = @"Open Video";
NSString *const EVOpenInSystemBrowser = @"Open System Browser";
NSString *const EVOpenInExternalApp = @"Open Other App";
NSString *const EVSelectAll = @"Select All";
NSString *const EVSelectService = @"Select Service";
NSString *const EVSelectSubscription = @"Select Subscription";
NSString *const EVSearchUser = @"Search By User";
NSString *const EVSearchTag = @"Search By Tag";
NSString *const EVSearchService = @"Search Service";
NSString *const EVSearch = @"Search";
NSString *const EVSubscribe = @"Subscribe";
NSString *const EVUnsubscribe = @"Unsubscribe";
NSString *const EVPurchase = @"Purchase";
NSString *const EVPurchaseCancel = @"Purchase Cancel";
NSString *const EVPurchaseOpen = @"Purchase Open";
NSString *const EVReachedEndOfStream = @"Reached End Of Stream";

NSString *const SizeNameLarge = @"large";
NSString *const SizeNameMedium = @"medium";
NSString *const SizeNameSmall = @"small";

NSString *const TabUnread = @"unread";
NSString *const TabPin = @"pin";
NSString *const TabSearch = @"search";

NSString *const ENReloadItemsRequest = @"ENReloadItemsRequest";
NSString *const ENReloadItemsSuccess = @"ENReloadItemsSuccess";
NSString *const ENReloadItemsFailure = @"ENReloadItemsFailure";
NSString *const ENOlderItemsRequest = @"ENOlderItemsRequest";
NSString *const ENOlderItemsSuccess = @"ENOlderItemsSuccess";
NSString *const ENOlderItemsFailure = @"ENOlderItemsFailure";
NSString *const ENNewerItemsRequest = @"ENNewerItemsRequest";
NSString *const ENNewerItemsSuccess = @"ENNewerItemsSuccess";
NSString *const ENNewerItemsFailure = @"ENNewerItemsFailure";
NSString *const ENCountersRequest = @"ENCountersRequest";
NSString *const ENCountersSuccess = @"ENCountersSuccess";
NSString *const ENCountersFailure = @"ENCountersFailure";
NSString *const ENSubscriptionsListRequest = @"ENSubscriptionsListRequest";
NSString *const ENSubscriptionsListSuccess = @"ENSubscriptionsListSuccess";
NSString *const ENSubscriptionsListFailure = @"ENSubscriptionsListFailure";
NSString *const ENSubscribeRequest = @"ENSubscribeRequest";
NSString *const ENSubscribeSuccess = @"ENSubscribeSuccess";
NSString *const ENSubscribeFailure = @"ENSubscribeFailure";
NSString *const ENUnsubscribeRequest = @"ENUnsubscribeRequest";
NSString *const ENUnsubscribeSuccess = @"ENUnsubscribeSuccess";
NSString *const ENUnsubscribeFailure = @"ENUnsubscribeFailure";
NSString *const ENReadAllItemsRequest = @"ENReadAllItemsRequest";
NSString *const ENReadAllItemseSuccess = @"ENReadAllItemseSuccess";
NSString *const ENReadAllItemsFailure = @"ENReadAllItemsFailure";
NSString *const ENReadItemsRequest = @"ENReadItemsRequest";
NSString *const ENReadItemseSuccess = @"ENReadItemseSuccess";
NSString *const ENReadItemsFailure = @"ENReadItemsFailure";
NSString *const ENPinItemsRequest = @"ENPinItemsRequest";
NSString *const ENPinItemsSuccess = @"ENPinItemsSuccess";
NSString *const ENPinItemsFailure = @"ENPinItemsFailure";
NSString *const ENUnpinItemsRequest = @"ENUnpinItemsRequest";
NSString *const ENUnpinItemsSuccess = @"ENUnpinItemsSuccess";
NSString *const ENUnpinItemsFailure = @"ENUnpinItemsFailure";
NSString *const ENSearchItemsRequest = @"ENSearchItemsRequest";
NSString *const ENSearchItemsSuccess = @"ENSearchItemsSuccess";
NSString *const ENSearchItemsFailure = @"ENSearchItemsFailure";
NSString *const ENLikeItemsRequest = @"ENLikeItemsRequest";
NSString *const ENLikeItemsSuccess = @"ENLikeItemsSuccess";
NSString *const ENLikeItemsFailure = @"ENLikeItemsFailure";

NSString *const ENRegisterByEmailRequest = @"ENRegisterByEmailRequest";
NSString *const ENRegisterByEmailSuccess = @"ENRegisterByEmailSuccess";
NSString *const ENRegisterByEmailFailure = @"ENRegisterByEmailFailure";
NSString *const ENRegisterByFacebookRequest = @"ENRegisterByFacebookRequest";
NSString *const ENRegisterByFacebookSuccess = @"ENRegisterByFacebookSuccess";
NSString *const ENRegisterByFacebookFailure = @"ENRegisterByFacebookFailure";
NSString *const ENRegisterByTwitterRequest = @"ENRegisterByTwitterRequest";
NSString *const ENRegisterByTwitterSuccess = @"ENRegisterByTwitterSuccess";
NSString *const ENRegisterByTwitterFailure = @"ENRegisterByTwitterFailure";
NSString *const ENRegisterByInstagramRequest = @"ENRegisterByInstagramRequest";
NSString *const ENRegisterByInstagramSuccess = @"ENRegisterByInstagramSuccess";
NSString *const ENRegisterByInstagramFailure = @"ENRegisterByInstagramFailure";
NSString *const ENLoginByEmailRequest = @"ENLoginByEmailRequest";
NSString *const ENLoginByEmailSuccess = @"ENLoginByEmailSuccess";
NSString *const ENLoginByEmailFailure = @"ENLoginByEmailFailure";
NSString *const ENLogout = @"ENLogout";
NSString *const ENRefreshProfileRequest = @"ENRefreshProfileRequest";
NSString *const ENRefreshProfileSuccess = @"ENRefreshProfileSuccess";
NSString *const ENRefreshProfileFailure = @"ENRefreshProfileFailure";
NSString *const ENRefreshProfileDone = @"ENRefreshProfileDone";

NSString *const EGCurrentUser = @"EGCurrentUser";
NSString *const EGUserToken = @"EGUserToken";
NSString *const EGSelectedSource = @"EGSelectedSource";
NSString *const EGSelectedService = @"EGSelectedService";
NSString *const EGSelectedSubscription = @"EGSelectedSubscription";
NSString *const EGOnboardingComplete = @"EGOnboardingComplete";
NSString *const EGSelectedTopBarOption = @"EGSelectedTopBarOption";
NSString *const EGSelectedSideBarOption = @"EGSelectedSideBarOption";
NSString *const EGReadItemIds = @"EGReadItemIds";

@implementation Constants {

}

@end