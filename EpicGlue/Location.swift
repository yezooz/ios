//
// Created by Marek Mikuliszyn on 22/06/16.
// Copyright (c) 2016 Only Epic Apps. All rights reserved.
//

import Foundation

struct Location {
    let lat: CGFloat
    let lon: CGFloat
    let name: String

    init(json JSON: [String : AnyObject]) {
        self.lat = json["lat"] as! Float
        self.lon = json["lon"] as! Float
        self.name = json["location_name"] as! String
    }
}