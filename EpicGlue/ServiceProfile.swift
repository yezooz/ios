//
// Created by Marek Mikuliszyn on 22/06/16.
// Copyright (c) 2016 Only Epic Apps. All rights reserved.
//

import Foundation

struct ServiceProfile {
    let profileId: Int
    let identifier: String
    let friendlyName: String?

    init(json JSON: [String:AnyObject]) {
        self.profileId = json["profile_id"] as! Int
        self.identifier = json["identifier"] as! String
        self.friendlyName = json["friendly_name"] as? String
    }
}