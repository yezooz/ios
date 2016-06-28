//
//  Common.swift
//  EpicGlue
//
//  Created by Marek Mikuliszyn on 21/06/16.
//  Copyright © 2016 Only Epic Apps. All rights reserved.
//

import Foundation

enum SelectedTab {
    case Unread, Glued
}

enum MediaSize: String {
    case Small = "small"
    case Medium = "medium"
    case Large = "large"
}

enum SelectedServiceAction {
    case Subscribe, Unsubscribe, Disconnect
}

enum SubscriptionListMode {
    case Unread, Glued, Manage, Add
}