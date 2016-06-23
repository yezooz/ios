//
// Created by Marek Mikuliszyn on 22/06/16.
// Copyright (c) 2016 Only Epic Apps. All rights reserved.
//

import Foundation

struct Media {
    let images: [Image]
    let videos: [Video]

    init(json: [String:AnyObject]) {
        for image in json["images"] as! [String:AnyObject] {
            self.images.append(Image(json: image))
        }

        for video in json["videos"] as! [String:AnyObject] {
            self.videos.append(Video(json: video))
        }
    }

    func numberOfImages() -> Int {
        return self.images.count
    }

    func numberOfVideos() -> Int {
        return self.videos.count
    }

    func largeImage() -> Image? {
        return nil
    }

    func mediumImage() -> Image? {
        return nil
    }

    func smallImage() -> Image? {
        return nil
    }

    func largeVideo() -> Video? {
        return nil
    }

    func mediumVideo() -> Video? {
        return nil
    }

    func smallVideo() -> Video? {
        return nil
    }
}