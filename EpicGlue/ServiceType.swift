//
// Created by Marek Mikuliszyn on 20/06/16.
// Copyright (c) 2016 Only Epic Apps. All rights reserved.
//

import Foundation

enum ServiceType: String {
    case HackerNews = "hacker_news"
    case Instagram = "instagram"
    case Twitter = "twitter"
    case Reddit = "reddit"
    case Kickstarter = "kickstarter"
    case ProductHunt = "product_hunt"
    case YouTube = "yt"
    case Facebook = "facebook"
    case Tumblr = "tumblr"
    case RSS = "rss"

    func name() -> String {
        return self.rawValue
    }
}