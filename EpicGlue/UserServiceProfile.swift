//
// Created by Marek Mikuliszyn on 22/06/16.
// Copyright (c) 2016 Only Epic Apps. All rights reserved.
//

import Foundation

struct UserServiceProfile {
    let user: User
    let service: Service
    let jsonProfile: [String:AnyObject]
    let isActive: Bool
    let createdAt: NSDate?
    let updatedAt: NSDate?
}