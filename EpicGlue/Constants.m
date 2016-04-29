//
// Created by Marek Mikuliszyn on 22/08/15.
// Copyright (c) 2015-16 OnlyEpicApps. All rights reserved.
//

#import "Constants.h"

#ifdef DEBUG
NSString *const ApiServer = @"http://192.168.1.103:7000";
//NSString *const ApiServer = @"http://api.epicglue.com";
NSString *const ApiVersion = @"v1";
NSString *const AnalyticsTokenAmplitude = @"ae40177224be872b49cd30a3736f28f5";
NSString *const UserAgent = @"Epic Glue App [DEV]";
#else
NSString *const ApiServer = @"http://api.epicglue.com";
NSString *const ApiVersion = @"v1";
NSString *const AnalyticsTokenAmplitude = @"7edf37d3065bbbc0a7710ec312dbcde0";
NSString *const UserAgent = @"Epic Glue App";
#endif

// TODO: remove
NSString *const NewItemsNotification = @"NewItemsNotification";
NSString *const NewerItemsAvailableNotification = @"NewerItemsAvailableNotification";
NSString *const OlderItemsAvailableNotification = @"OlderItemsAvailableNotification";
NSString *const ShredItemNotification = @"ShredItemNotification";
NSString *const PinItemNotification = @"PinItemNotification";
NSString *const SubscriptionsProcessedNotification = @"SubscriptionsProcessedNotification";
NSString *const ServicesProcessedNotification = @"ServicesProcessedNotification";
NSString *const CountersUpdatedNotification = @"CountersUpdatedNotification";

NSString *const EGCurrentUser = @"EGCurrentUser";
NSString *const EGUserToken = @"EGUserToken";
NSString *const EGSelectedSource = @"EGSelectedSource";
NSString *const EGSelectedService = @"EGSelectedService";
NSString *const EGSelectedSubscription = @"EGSelectedSubscription";
NSString *const EGOnboardingComplete = @"EGOnboardingComplete";
NSString *const EGSelectedTopBarOption = @"EGSelectedTopBarOption";
NSString *const EGSelectedSideBarOption = @"EGSelectedSideBarOption";
NSString *const EGReadItemIds = @"EGReadItemIds";
NSString *const EGSubscriptionListMode = @"EGSubscriptionListMode";

// Epic Event
NSString *const EVAppOpen = @"App Open";
NSString *const EVAppOpenAnonymous = @"App Open Anonymous";
NSString *const EVAppClose = @"App Close";
NSString *const EVAppCloseAnonymous = @"App Close Anonymous";
NSString *const EVAppReopen = @"App Reopen";
NSString *const EVLogin = @"Login";
NSString *const EVAPISuccess = @"API Success";
NSString *const EVAPIFail = @"API Fail";
NSString *const EVGetItems = @"Get Items";
NSString *const EVGetNewerItems = @"Get Newer Items";
NSString *const EVGetOlderItems = @"Get Older Items";
NSString *const EVReadAll = @"Read All";
NSString *const EVReadItem = @"Read Item";
NSString *const EVGlueItem = @"Glue Item";
NSString *const EVUnglueItem = @"Unglue Item";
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
NSString *const EVPurchaseRestore = @"Purchase Restored";
NSString *const EVPurchaseOpen = @"Purchase Open";
NSString *const EVPurchaseStart = @"Purchase Start";
NSString *const EVPurchaseAcknowledged = @"Purchase Acknowledged";
NSString *const EVPurchasesAcknowledged = @"All Purchases Acknowledged";
NSString *const EVReachedEndOfStream = @"Reached End Of Stream";

// Epic Notifications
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
NSString *const ENReloadSubscriptionLists = @"ENReloadSubscriptionLists";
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
NSString *const ENReadAllItemsSuccess = @"ENReadAllItemsSuccess";
NSString *const ENReadAllItemsFailure = @"ENReadAllItemsFailure";
NSString *const ENReadItemsRequest = @"ENReadItemsRequest";
NSString *const ENReadItemsSuccess = @"ENReadItemsSuccess";
NSString *const ENReadItemsFailure = @"ENReadItemsFailure";
NSString *const ENGlueItemsRequest = @"ENGlueItemsRequest";
NSString *const ENGlueItemsSuccess = @"ENGlueItemsSuccess";
NSString *const ENGlueItemsFailure = @"ENGlueItemsFailure";
NSString *const ENUnglueItemsRequest = @"ENUnglueItemsRequest";
NSString *const ENUnglueItemsSuccess = @"ENUnglueItemsSuccess";
NSString *const ENUnglueItemsFailure = @"ENUnglueItemsFailure";
NSString *const ENSearchItemsRequest = @"ENSearchItemsRequest";
NSString *const ENSearchItemsSuccess = @"ENSearchItemsSuccess";
NSString *const ENSearchItemsFailure = @"ENSearchItemsFailure";
NSString *const ENLikeItemsRequest = @"ENLikeItemsRequest";
NSString *const ENLikeItemsSuccess = @"ENLikeItemsSuccess";
NSString *const ENLikeItemsFailure = @"ENLikeItemsFailure";

// Register & Login
NSString *const ENRegisterByEmailRequest = @"ENRegisterByEmailRequest";
NSString *const ENRegisterByEmailSuccess = @"ENRegisterByEmailSuccess";
NSString *const ENRegisterByEmailFailure = @"ENRegisterByEmailFailure";
NSString *const ENRegisterByDeviceIdRequest = @"ENRegisterByDeviceIdRequest";
NSString *const ENRegisterByDeviceIdSuccess = @"ENRegisterByDeviceIdSuccess";
NSString *const ENRegisterByDeviceIdFailure = @"ENRegisterByDeviceIdFailure";
NSString *const ENLoginByEmailRequest = @"ENLoginByEmailRequest";
NSString *const ENLoginByEmailSuccess = @"ENLoginByEmailSuccess";
NSString *const ENLoginByEmailFailure = @"ENLoginByEmailFailure";
NSString *const ENLogout = @"ENLogout";
NSString *const ENRefreshProfileRequest = @"ENRefreshProfileRequest";
NSString *const ENRefreshProfileSuccess = @"ENRefreshProfileSuccess";
NSString *const ENRefreshProfileFailure = @"ENRefreshProfileFailure";
NSString *const ENRefreshProfileDone = @"ENRefreshProfileDone";
NSString *const ENPaymentsAcknowledged = @"ENPaymentsAcknowledged";

@implementation Constants

@end