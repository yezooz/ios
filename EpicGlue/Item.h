//
// Created by Marek Mikuliszyn on 19/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "Model.h"

@class UIColor;
@class Media;

@interface Item : Model

@property(readonly) NSString *itemId;
@property(readonly) NSString *author;
@property(readonly) Media *authorMedia;
@property(readonly) Media *media;
@property(readonly) NSString *itemType;
@property(readonly) NSString *mediaType;
@property(readonly) NSString *service;
@property(readonly) NSString *title;
@property(readonly, copy) NSString *description;
@property(readonly) NSString *url;
@property(readonly) NSString *urlIn;
@property(readonly) NSString *urlExt;
@property(readonly) NSArray *tags;
@property(nonatomic) BOOL isRead;
@property(nonatomic) BOOL hasPin;
@property(readonly) float lat;
@property(readonly) float lon;
@property(readonly) NSString *locationName;
@property(readonly) NSNumber *points;
@property(readonly) NSNumber *comments;
@property(readonly) NSArray *subs;
@property(readonly) NSDate *contentCreatedAt;
@property(readonly) NSDate *createdAt;
@property(readonly) NSDate *updatedAt;

+ (Item *) fromJSON:(NSDictionary *)json;

- (NSString *) getSourceDescription;

@end