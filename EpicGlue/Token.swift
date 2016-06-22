//
// Created by Marek Mikuliszyn on 22/06/16.
// Copyright (c) 2016 Only Epic Apps. All rights reserved.
//

import Foundation

struct Token {
    let profile: ServiceProfile
    let token: String
    let tokenSecret: String?
    let refreshToken: String?
    let resetAt: NSDate?
    let isActive: Bool
    let createdAt: NSDate
    let updatedAt: NSDate?
}