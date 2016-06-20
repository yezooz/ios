//
//  Item.swift
//  EpicGlue
//
//  Created by Marek Mikuliszyn on 20/06/16.
//  Copyright © 2016 Only Epic Apps. All rights reserved.
//

@import Media

import Foundation

class Item {
    let itemId: String
    let author: String
    let authorMedia: Media?
    let media: Media?
    let itemType: ItemType
    let mediaType: MediaType
    let service: Service
    
    init(json: [String : AnyObject]) {
        self.itemId = json["id"] as! String
        
    }
}

//@property(readonly) NSString *itemId;
//@property(readonly) NSString *author;
//@property(readonly) Media *authorMedia;
//@property(readonly) Media *media;
//@property(readonly) NSString *itemType;
//@property(readonly) NSString *mediaType;
//@property(readonly) NSString *service;
//@property(readonly) NSString *title;
//@property(readonly) NSString *itemDescription;
//@property(readonly) NSString *url;
//@property(readonly) NSString *urlIn;
//@property(readonly) NSString *urlExt;
//@property(readonly) NSArray *tags;
//@property(nonatomic) BOOL isRead;
//@property(nonatomic) BOOL isGlued;
//@property(readonly) Location *location;
//@property(readonly) NSInteger points;
//@property(readonly) NSInteger comments;
//@property(readonly) NSArray *subs;
//@property(readonly) NSDate *contentCreatedAt;
//@property(readonly) NSDate *createdAt;
//@property(readonly) NSDate *updatedAt;
//
//- (NSString *)getSourceDescription;