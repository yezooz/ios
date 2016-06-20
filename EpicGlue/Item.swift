//
//  Item.swift
//  EpicGlue
//
//  Created by Marek Mikuliszyn on 20/06/16.
//  Copyright © 2016 Only Epic Apps. All rights reserved.
//

import Foundation

class Item {
    let itemId: String
    let author: String
    let authorMedia: Media?
    let media: Media?
    let itemType: ItemType
    let mediaType: MediaType
    let service: Service
    let title: String?
    let description: String?
    let url: String
    let urlIn: String?
    let urlExt: String?
    let tags: [String]?
    let isRead: Bool
    let isGlued: Bool
    let location: Location?
    let points: Int?
    let comments: Int?
    let subs: [Int]
    let createdAt: Date
    let updatedAt: Date
    
    init(json: [String : AnyObject]) {
        self.itemId = json["id"] as! String
        self.author = json["author"] as! String
    }

    func getSourceDescription() -> String {
        return ""
    }
}