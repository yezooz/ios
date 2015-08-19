//
// Created by Marek Mikuliszyn on 19/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>

@class UIColor;

@interface Item : NSObject

@property(readonly) NSString *itemId;
@property(readonly) NSString *author;
@property(readonly) NSString *authorImage;
@property(readonly) NSString *authorImageLarge;
@property(readonly) NSString *image;
@property(readonly) NSInteger imageWidth;
@property(readonly) NSInteger imageHeight;
@property(readonly) NSString *imageSmall;
@property(readonly) NSInteger imageSmallWidth;
@property(readonly) NSInteger imageSmallHeight;
@property(readonly) NSString *imageLarge;
@property(readonly) NSInteger imageLargeWidth;
@property(readonly) NSInteger imageLargeHeight;
@property(readonly) NSString *video;
@property(readonly) NSInteger videoWidth;
@property(readonly) NSInteger videoHeight;
@property(readonly) NSString *videoLarge;
@property(readonly) NSInteger videoLargeWidth;
@property(readonly) NSInteger videoLargeHeight;
@property(readonly) NSString *itemType;
@property(readonly) NSString *mediaType;
@property(readonly) NSString *service;
@property(readonly) NSString *title;
@property(readonly) NSString *description;
@property(readonly) NSString *url;
@property(readonly) NSString *urlIn;
@property(readonly) NSString *urlExt;
@property(readonly) NSArray *tags;
@property(readonly) BOOL isRead;
@property(readonly) BOOL hasPin;
@property(readonly) float lat;
@property(readonly) float lon;
@property(readonly) NSString *locationName;
@property(readonly) NSInteger points;
@property(readonly) NSInteger comments;
@property(readonly) NSDate *contentCreatedAt;
@property(readonly) NSDate *createdAt;
@property(readonly) NSDate *updatedAt;

- (id)initWithJSON:(NSDictionary *)json;

+ (Item *)fromJSON:(NSDictionary *)json;

- (UIColor *)colorForItem;

@end