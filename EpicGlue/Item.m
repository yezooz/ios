//
// Created by Marek Mikuliszyn on 19/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "Item.h"
#import "DateParser.h"

@implementation Item {

@private
    NSString *_itemId;
    NSString *_author;
    NSString *_authorImage;
    NSString *_authorImageLarge;
    NSString *_image;
    NSString *_imageSmall;
    NSString *_imageLarge;
    NSString *_itemType;
    NSString *_mediaType;
    NSString *_service;
    NSString *_title;
    NSString *_description;
    NSString *_url;
    NSArray *_tags;
    BOOL _isRead;
    BOOL _hasPin;
    float _lat;
    float _lon;
    NSString *_locationName;
    NSInteger _points;
    NSInteger _comments;
    NSDate *_contentCreatedAt;
    NSDate *_createdAt;
    NSDate *_updatedAt;
    NSString *_videoLarge;
    NSString *_video;
    NSInteger _videoLargeHeight;
    NSInteger _videoLargeWidth;
    NSInteger _videoHeight;
    NSInteger _videoWidth;
    NSInteger _imageLargeHeight;
    NSInteger _imageLargeWidth;
    NSInteger _imageSmallHeight;
    NSInteger _imageSmallWidth;
    NSInteger _imageHeight;
    NSInteger _imageWidth;
}


@synthesize itemId = _itemId;
@synthesize author = _author;
@synthesize authorImage = _authorImage;
@synthesize authorImageLarge = _authorImageLarge;
@synthesize image = _image;
@synthesize imageSmall = _imageSmall;
@synthesize imageLarge = _imageLarge;
@synthesize itemType = _itemType;
@synthesize mediaType = _mediaType;
@synthesize service = _service;
@synthesize title = _title;
@synthesize description = _description;
@synthesize url = _url;
@synthesize tags = _tags;
@synthesize isRead = _isRead;
@synthesize hasPin = _hasPin;
@synthesize lat = _lat;
@synthesize lon = _lon;
@synthesize locationName = _locationName;
@synthesize points = _points;
@synthesize comments = _comments;
@synthesize contentCreatedAt = _contentCreatedAt;
@synthesize createdAt = _createdAt;
@synthesize updatedAt = _updatedAt;

@synthesize videoLarge = _videoLarge;
@synthesize video = _video;

@synthesize videoLargeHeight = _videoLargeHeight;
@synthesize videoLargeWidth = _videoLargeWidth;
@synthesize videoHeight = _videoHeight;
@synthesize videoWidth = _videoWidth;
@synthesize imageLargeHeight = _imageLargeHeight;
@synthesize imageLargeWidth = _imageLargeWidth;
@synthesize imageSmallHeight = _imageSmallHeight;
@synthesize imageSmallWidth = _imageSmallWidth;
@synthesize imageHeight = _imageHeight;
@synthesize imageWidth = _imageWidth;

+ (Item *)instance {
    static Item *_instance = nil;

    @synchronized (self) {
        if (_instance == nil) {
            _instance = [[self alloc] init];
        }
    }

    return _instance;
}

+ (Item *)fromJSON:(NSDictionary *)j {

    Item *i = [[Item alloc] init];

    i.itemId = [j objectForKey:@"id"];
    i.author = [j objectForKey:@"author"];
    i.authorImage = [j objectForKey:@"author_image"];
    i.authorImageLarge = [j objectForKey:@"author_image_large"];
    i.image = [j objectForKey:@"image"];
    i.imageWidth = [[j objectForKey:@"image_width"] integerValue];
    i.imageHeight = [[j objectForKey:@"image_height"] integerValue];
    i.imageSmall = [j objectForKey:@"image_small"];
    i.imageSmallWidth = [[j objectForKey:@"image_small_width"] integerValue];
    i.imageSmallHeight = [[j objectForKey:@"image_small_height"] integerValue];
    i.imageLarge = [j objectForKey:@"image_large"];
    i.imageLargeWidth = [[j objectForKey:@"image_large_width"] integerValue];
    i.imageLargeHeight = [[j objectForKey:@"image_large_height"] integerValue];
    i.video = [j objectForKey:@"video"];
    i.videoWidth = [[j objectForKey:@"video_width"] integerValue];
    i.videoHeight = [[j objectForKey:@"video_height"] integerValue];
    i.videoLarge = [j objectForKey:@"video_large"];
    i.videoLargeWidth = [[j objectForKey:@"video_large_width"] integerValue];
    i.videoLargeHeight = [[j objectForKey:@"video_large_height"] integerValue];
    i.itemType = [j objectForKey:@"item_type"];
    i.mediaType = [j objectForKey:@"media_type"];
    i.service = [j objectForKey:@"service"];
    i.title = [j objectForKey:@"title"];
    i.description = [j objectForKey:@"description"];
    i.url = [j objectForKey:@"url"];
    i.points = [[j objectForKey:@"points"] integerValue];
    i.comments = [[j objectForKey:@"comments"] integerValue];
    i.tags = [j objectForKey:@"tags"];
    i.locationName = [j objectForKey:@"location_name"];
    i.createdAt = [DateParser dateFromString:[j objectForKey:@"created_at"]];
    i.updatedAt = [DateParser dateFromString:[j objectForKey:@"updated_at"]];

    if ([j objectForKey:@"lat"] != nil) {
        i.lat = [[j objectForKey:@"lat"] floatValue];
    }
    if ([j objectForKey:@"lon"] != nil) {
        i.lat = [[j objectForKey:@"lon"] floatValue];
    }

    return i;
}

@end