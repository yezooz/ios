//
//  Common.swift
//  EpicGlue
//
//  Created by Marek Mikuliszyn on 21/06/16.
//  Copyright © 2016 Only Epic Apps. All rights reserved.
//

import Foundation

@objc enum SelectedTab: Int {
    case SelectedTabUnread
    case SelectedTabGlued
}

@objc enum MediaSize: Int {
    case MediaSizeSmall
    case MediaSizeMedium
    case MediaSizeLarge
    case MediaSizeUnknown

    init(name: String) {
        if name == "large" {
            return .MediaSizeLarge
        }
        if name == "medium" {
            return .MediaSizeMedium
        }
        if name == "small" {
            return .MediaSizeSmall
        }

        return .MediaSizeUnknown
    }
}

@objc enum SelectedServiceAction: Int {
    case SelectedServiceActionSubscribe
    case SelectedServiceActionUnsubscribe
    case SelectedServiceActionDisconnect
}

@objc enum SubscriptionListMode: Int {
    case SubscriptionListModeUnread
    case SubscriptionListModeGlued
    case SubscriptionListModeManage
    case SubscriptionListModeAdd
}