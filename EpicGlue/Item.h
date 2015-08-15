//
// Created by Marek Mikuliszyn on 19/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface Item : NSObject

@property(nonatomic) NSString *itemId;
@property(nonatomic) NSString *author;
@property(nonatomic) NSString *authorImage;
@property(nonatomic) NSString *authorImageLarge;
@property(nonatomic) NSString *image;
@property(nonatomic) NSInteger imageWidth;
@property(nonatomic) NSInteger imageHeight;
@property(nonatomic) NSString *imageSmall;
@property(nonatomic) NSInteger imageSmallWidth;
@property(nonatomic) NSInteger imageSmallHeight;
@property(nonatomic) NSString *imageLarge;
@property(nonatomic) NSInteger imageLargeWidth;
@property(nonatomic) NSInteger imageLargeHeight;
@property(nonatomic) NSString *video;
@property(nonatomic) NSInteger videoWidth;
@property(nonatomic) NSInteger videoHeight;
@property(nonatomic) NSString *videoLarge;
@property(nonatomic) NSInteger videoLargeWidth;
@property(nonatomic) NSInteger videoLargeHeight;
@property(nonatomic) NSString *itemType;
@property(nonatomic) NSString *mediaType;
@property(nonatomic) NSString *service;
@property(nonatomic) NSString *title;
@property(nonatomic) NSString *description;
@property(nonatomic) NSString *url;
@property(nonatomic) NSArray *tags;
@property(nonatomic) BOOL isRead;
@property(nonatomic) BOOL hasPin;
@property(nonatomic) float lat;
@property(nonatomic) float lon;
@property(nonatomic) NSString *locationName;
@property(nonatomic) NSInteger points;
@property(nonatomic) NSInteger comments;
@property(nonatomic) NSDate *contentCreatedAt;
@property(nonatomic) NSDate *createdAt;
@property(nonatomic) NSDate *updatedAt;

+ (Item *)fromJSON:(NSDictionary *)json;

+ (Item *)instance;

@end