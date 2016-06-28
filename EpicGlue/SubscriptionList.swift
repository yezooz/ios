//
// Created by Marek Mikuliszyn on 27/06/16.
// Copyright (c) 2016 Only Epic Apps. All rights reserved.
//

import Foundation

struct SubscriptionList {
    let list: [Service]

    subscript(index: Int) -> Service {
        get {
            return list[index]
        }

        set {
            list[index] = newValue
        }
    }

    var count: Int {
        return list.count()
    }
}