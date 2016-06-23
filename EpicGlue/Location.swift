//
// Created by Marek Mikuliszyn on 22/06/16.
// Copyright (c) 2016 Only Epic Apps. All rights reserved.
//

import Foundation

struct Location {
    let lat: Double
    let lon: Double
    let name: String

    init(json: [String:AnyObject]) {
        self.lat = json["lat"] as! Double
        self.lon = json["lon"] as! Double
        self.name = json["location_name"] as! String
    }
}