//
// Created by Marek Mikuliszyn on 22/06/16.
// Copyright (c) 2016 Only Epic Apps. All rights reserved.
//

import Foundation

struct ServiceProfile {
    let id: Int
    let identifier: String
    let friendlyName: String?

    init(json JSON: [String:AnyObject]) {
        self.id = json["profile_id"] as! Int
        self.identifier = json["identifier"] as! String
        self.friendlyName = json["friendly_name"] as? String
    }
}