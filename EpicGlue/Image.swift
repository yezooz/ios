//
// Created by Marek Mikuliszyn on 22/06/16.
// Copyright (c) 2016 Only Epic Apps. All rights reserved.
//

import Foundation

struct Image {
    let sizeName: MediaSize
    let url: NSURL
    let width: Int
    let height: Int

    init(json JSON: [String: AnyObject]) {
        self.sizeName = ItemType(rawValue: json["size_name"] as! String)!
        self.url = json["url"] as! String
        self.width = json["width"] as! Int
        self.height = json["height"] as! Int
    }

    func ratio() -> CGFloat {
        return height / width
    }
}