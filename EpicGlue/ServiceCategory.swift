//
// Created by Marek Mikuliszyn on 22/06/16.
// Copyright (c) 2016 Only Epic Apps. All rights reserved.
//

import Foundation

struct ServiceCategory {
    let categoryId: Int
    let name: String
    let icon: String?

    init(json JSON: [String:AnyObject]) {
        self.categoryId = json["id"] as! Int
        self.name = json["name"] as! String
        self.icon = json["icon"] as? String
    }
}