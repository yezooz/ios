//
//  Item.swift
//  EpicGlue
//
//  Created by Marek Mikuliszyn on 20/06/16.
//  Copyright © 2016 Only Epic Apps. All rights reserved.
//

import Foundation

class Item: NSObject {
    let id: String
    let author: String
    let authorMedia: Media?
    let media: Media?
    let itemType: ItemType
    let mediaType: MediaType
    let service: Service
    let title: String?
    let description: String?
    let url: String?
    let urlIn: String?
    let urlExt: String?
    let tags: [String]?
    let isRead: Bool
    let isGlued: Bool
    let location: Location?
    let points: Int
    let comments: Int
    let subs: [Int]
    let createdAt: NSDate
    let updatedAt: NSDate
    
    init(json: [String : AnyObject]) {
        self.id = json["id"] as! String
        self.author = json["author"] as! String
        self.itemType = ItemType(rawValue: json["item_type"] as! String)!
        self.mediaType = MediaType(rawValue: json["media_type"] as! String)!
        self.service = Service(rawValue: json["service"]!["short_name"] as! String)!
        self.title = json["title"] as? String
        self.description = json["description"] as? String
        self.url = json["url"] as? String
        self.urlIn = json["url_in"] as? String
        self.urlExt = json["url_ext"] as? String
        self.points = json["points"] as! Int
        self.comments = json["comments"] as! Int
        self.tags = json["tags"] as? [String]
        self.subs = json["subs"] as! [Int]
        self.isRead = json["is_read"] as! Bool
        self.isGlued = json["is_glued"] as! Bool
        self.createdAt = json["created_at"] as! NSDate
        self.updatedAt = json["updated_at"] as! NSDate

        if let location = json["location"] as? [String:AnyObject] {
            self.location = Location(JSON: location)
        } else {
            self.location = nil
        }

        if let media = json["media"] as? [String:AnyObject] {
            self.media = Media(JSON: media)
        } else {
            self.media = nil
        }

        if let authorMedia = json["author_media"] as? [String:AnyObject] {
            self.authorMedia = Media(JSON: authorMedia)
        } else {
            self.authorMedia = nil
        }
    }
}