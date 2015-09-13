//
// Created by Marek Mikuliszyn on 10/09/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>

@class Image;
@class Video;


@interface Media : NSObject

@property (readonly) NSArray *images;
@property (readonly) NSArray *videos;

- (id)initWithJSON:(NSDictionary *)json;

+ (Media *)fromJSON:(NSDictionary *)j;

- (int)numberOfImages;
- (int)numberOfVideos;

- (Image *)largeImage;
- (Image *)mediumImage;
- (Image *)smallImage;

- (Video *)largeVideo;
- (Video *)mediumVideo;
- (Video *)smallVideo;

@end