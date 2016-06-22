//
// Created by Marek Mikuliszyn on 22/06/16.
// Copyright (c) 2016 Only Epic Apps. All rights reserved.
//

import Foundation

class Plan {
    let name: String
    let planDescription: String
    let productId: String
    let benefits: String
    let price: Double
    let ttl: Int
    let ttlDescription: String

    init(json JSON: [String:AnyObject]) {
        self.name = json["name"] as! String
        self.planDescription = json["description"] as! String
        self.productId = json["product_id"] as! String
        self.benefits = json["benefits"] as! String
        self.ttl = json["ttl"] as! Int
        self.ttlDescription = json["ttl_description"] as! String
    }

    func isFree() -> Bool {
        return self.price == 0
    }

    func isPurchasable() -> Bool {
        return self.productId != ""
    }

    func price() -> String {
        if self.price == 0 {
            return "Free"
        }

        return String(format: "%.2f", self.price)
    }
}
