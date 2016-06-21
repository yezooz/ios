//
//  Common.swift
//  EpicGlue
//
//  Created by Marek Mikuliszyn on 21/06/16.
//  Copyright © 2016 Only Epic Apps. All rights reserved.
//

import Foundation

enum SelectedTab {
    case SelectedTabUnread
    case SelectedTabGlued
}

enum MediaSize {
    case MediaSizeSmall
    case MediaSizeMedium
    case MediaSizeLarge
    case MediaSizeUnknown
}

enum SelectedServiceAction {
    case SelectedServiceActionSubscribe
    case SelectedServiceActionUnsubscribe
    case SelectedServiceActionDisconnect
}

enum SubscriptionListMode {
    case SubscriptionListModeUnread
    case SubscriptionListModeGlued
    case SubscriptionListModeManage
    case SubscriptionListModeAdd
}