//
// Created by Marek Mikuliszyn on 23/06/16.
// Copyright (c) 2016 Only Epic Apps. All rights reserved.
//

import Foundation

struct Subscription {
    let id: Int
    let icon: String?
    let value: String?
    let lastRefreshAt: NSDate?
    let status: String
    let hasSubscribed: Bool
    let counter: Counter

    init(json JSON: [String: AnyObject]) {
        self.id = json["id"] as! Int
        self.icon = json["icon"] as? String
        self.value = json["value"] as? String
        self.hasSubscribed = true
        self.counter = Counter()
    }

    init(subscriptionId: Int) {
        self.id = subscriptionId
    }
}