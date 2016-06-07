//
// Created by Marek Mikuliszyn on 22/08/15.
// Copyright (c) 2015-16 OnlyEpicApps. All rights reserved.
//

#import "Constants.h"

#ifdef DEBUG
NSString *const ApiServer = @"http://192.168.1.103:7000";
//NSString *const ApiServer = @"https://api.epicglue.com";
NSString *const ApiVersion = @"v1";
NSString *const AnalyticsTokenAmplitude = @"ae40177224be872b49cd30a3736f28f5";
NSString *const UserAgent = @"Epic Glue App [DEV]";
#else
NSString *const ApiServer = @"https://api.epicglue.com";
NSString *const ApiVersion = @"v1";
NSString *const AnalyticsTokenAmplitude = @"7edf37d3065bbbc0a7710ec312dbcde0";
NSString *const UserAgent = @"EpicGlue App";
#endif

// Keys
NSString *const kCurrentUser = @"kCurrentUser";
NSString *const kUserToken = @"kUserToken";
NSString *const kSelectedSource = @"kSelectedSource";
NSString *const kSelectedService = @"kSelectedService";
NSString *const kSelectedSubscription = @"kSelectedSubscription";
NSString *const kOnboardingComplete = @"kOnboardingComplete";
NSString *const kSelectedTopBarOption = @"kSelectedTopBarOption";
NSString *const kSelectedSideBarOption = @"kSelectedSideBarOption";
NSString *const kReadItemIds = @"kReadItemIds";
NSString *const kSubscriptionListMode = @"kSubscriptionListMode";
NSString *const kNeverHadSubscription = @"kNeverHadSubscription";

// Epic Notifications
NSString *const ENItems = @"ENItems";
NSString *const ENOlderItems = @"ENOlderItems";
NSString *const ENNewerItems = @"ENNewerItems";
NSString *const ENCounters = @"ENCounters";
NSString *const ENSubscriptionList = @"ENSubscriptionsList";
NSString *const ENSubscribed = @"ENSubscribed";
NSString *const ENUnsubscribed = @"ENUnsubscribed";
NSString *const ENReadAllItems = @"ENReadAllItems";
NSString *const ENRead = @"ENRead";
NSString *const ENGlued = @"ENGlued";
NSString *const ENUnglued = @"ENUnglued";
NSString *const ENRegisteredDevice = @"ENRegisteredDevice";
NSString *const ENLoggedIn = @"ENLoggedIn";
NSString *const ENLogout = @"ENLogout";
NSString *const ENRefreshedProfile = @"ENRefreshedProfile";
NSString *const ENPaymentsAcknowledged = @"ENPaymentsAcknowledged";

// Epic Events
NSString *const EVAppOpen = @"open.app";
NSString *const EVAppClose = @"close.app";
NSString *const EVAppReopen = @"re.open.app";
NSString *const EVLogin = @"login";
NSString *const EVGetItems = @"get.items";
NSString *const EVGetNewerItems = @"newer.get.items";
NSString *const EVGetOlderItems = @"older.get.items";
NSString *const EVReadAll = @"all.read.items";
NSString *const EVReadItem = @"read.items";
NSString *const EVGlueItem = @"glue.items";
NSString *const EVUnglueItem = @"unglue.items";
NSString *const EVReachedEndOfStream = @"eos.items";
NSString *const EVOpenImage = @"image.click.items";
NSString *const EVOpenVideo = @"video.click.items";
NSString *const EVOpenLink = @"link.click.items";
NSString *const EVFeedback = @"feedback";
NSString *const EVOpenInSystemBrowser = @"system.link.click.items";
NSString *const EVSelectAll = @"all.select";
NSString *const EVSelectService = @"service.select";
NSString *const EVSelectSubscription = @"subscription.select";
NSString *const EVSearchUser = @"user.search";
NSString *const EVSearchTag = @"tag.search";
NSString *const EVSearchService = @"service.search";
NSString *const EVSearch = @"search";
NSString *const EVSubscribe = @"subscribe";
NSString *const EVUnsubscribe = @"unsubscribe";
NSString *const EVPurchase = @"purchase";
NSString *const EVPurchaseCancel = @"cancel.purchase";
NSString *const EVPurchaseRestore = @"restore.purchase";
NSString *const EVPurchaseOpen = @"open.purchase";
NSString *const EVPurchaseStart = @"start.purchase";
NSString *const EVPurchaseAcknowledged = @"ack.purchase";
NSString *const EVPurchasesAcknowledged = @"all.ack.purchase";

@implementation Constants

@end