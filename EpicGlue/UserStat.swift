//
// Created by Marek Mikuliszyn on 22/06/16.
// Copyright (c) 2016 Only Epic Apps. All rights reserved.
//

import Foundation

struct UserStat {
    let user: User
    let profile: ServiceProfile
    let date: NSDate
    let key: String
    let value: String?
    let createdAt: NSDate
    let updatedAt: NSDate?
}