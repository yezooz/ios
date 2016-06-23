//
// Created by Marek Mikuliszyn on 22/06/16.
// Copyright (c) 2016 Only Epic Apps. All rights reserved.
//

import Foundation

class User {
    let id: Int
    let username: String
    let email: String
    let plan: Plan

    init(json: [String:AnyObject]) {
        self.id = json["id"] as! Int
        self.username = json["username"] as! String
        self.email = json["email"] as! String
        self.plan = Plan(json: json["plan"] as! [String:AnyObject])
    }
}