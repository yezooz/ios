//
//  Constants.swift
//  EpicGlue
//
//  Created by Marek Mikuliszyn on 22/06/16.
//  Copyright © 2016 Only Epic Apps. All rights reserved.
//

import Foundation

struct Constants {
    
#if DEBUG
    static let ApiServer = "http://192.168.1.103:7000"
    static let ApiVersion = "v1"
    static let AnalyticsTokenAmplitude = "ae40177224be872b49cd30a3736f28f5"
    static let UserAgent = "Epic Glue App [DEV]"
#else
    static let ApiServer = "https://api.epicglue.com"
    static let ApiVersion = "v1"
    static let AnalyticsTokenAmplitude = "7edf37d3065bbbc0a7710ec312dbcde0"
    static let UserAgent = "EpicGlue App"
#endif
    
    // Keys
    static let kCurrentUser = "kCurrentUser"
    static let kUserToken = "kUserToken"
    static let kSelectedSource = "kSelectedSource"
    static let kSelectedService = "kSelectedService"
    static let kSelectedSubscription = "kSelectedSubscription"
    static let kOnboardingComplete = "kOnboardingComplete"
    static let kSelectedTopBarOption = "kSelectedTopBarOption"
    static let kSelectedSideBarOption = "kSelectedSideBarOption"
    static let kReadItemIds = "kReadItemIds"
    static let kSubscriptionListMode = "kSubscriptionListMode"
    static let kNeverHadSubscription = "kNeverHadSubscription"
    
    // Epic Notifications
    static let ENItems = "ENItems"
    static let ENOlderItems = "ENOlderItems"
    static let ENNewerItems = "ENNewerItems"
    static let ENCounters = "ENCounters"
    static let ENSubscriptionList = "ENSubscriptionsList"
    static let ENSubscribed = "ENSubscribed"
    static let ENUnsubscribed = "ENUnsubscribed"
    static let ENReadAllItems = "ENReadAllItems"
    static let ENRead = "ENRead"
    static let ENGlued = "ENGlued"
    static let ENUnglued = "ENUnglued"
    static let ENRegisteredDevice = "ENRegisteredDevice"
    static let ENLoggedIn = "ENLoggedIn"
    static let ENLogout = "ENLogout"
    static let ENRefreshedProfile = "ENRefreshedProfile"
    static let ENPaymentsAcknowledged = "ENPaymentsAcknowledged"
    
    // Epic Events
    static let EVAppOpen = "open.app"
    static let EVAppClose = "close.app"
    static let EVAppReopen = "re.open.app"
    static let EVLogin = "login"
    static let EVGetItems = "get.items"
    static let EVGetNewerItems = "newer.get.items"
    static let EVGetOlderItems = "older.get.items"
    static let EVReadAll = "all.read.items"
    static let EVReadItem = "read.items"
    static let EVGlueItem = "glue.items"
    static let EVUnglueItem = "unglue.items"
    static let EVReachedEndOfStream = "eos.items"
    static let EVOpenImage = "image.click.items"
    static let EVOpenVideo = "video.click.items"
    static let EVOpenLink = "link.click.items"
    static let EVFeedback = "feedback"
    static let EVOpenInSystemBrowser = "system.link.click.items"
    static let EVSelectAll = "all.select"
    static let EVSelectService = "service.select"
    static let EVSelectSubscription = "subscription.select"
    static let EVSearchUser = "user.search"
    static let EVSearchTag = "tag.search"
    static let EVSearchService = "service.search"
    static let EVSearch = "search"
    static let EVSubscribe = "subscribe"
    static let EVUnsubscribe = "unsubscribe"
    static let EVPurchase = "purchase"
    static let EVPurchaseCancel = "cancel.purchase"
    static let EVPurchaseRestore = "restore.purchase"
    static let EVPurchaseOpen = "open.purchase"
    static let EVPurchaseStart = "start.purchase"
    static let EVPurchaseAcknowledged = "ack.purchase"
    static let EVPurchasesAcknowledged = "all.ack.purchase"
}
