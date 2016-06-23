//
// Created by Marek Mikuliszyn on 22/06/16.
// Copyright (c) 2016 Only Epic Apps. All rights reserved.
//

import Foundation

struct Image {
    let sizeName: MediaSize
    let url: NSURL?
    let width: Int
    let height: Int

    init(json: [String:AnyObject]) {
        self.sizeName = MediaSize(name: json["size_name"] as! String)
        self.url = NSURL(string: json["url"] as! String)
        self.width = json["width"] as! Int
        self.height = json["height"] as! Int
    }

    func ratio() -> CGFloat {
        return CGFloat(height) / CGFloat(width)
    }
}