//
// Created by Marek Mikuliszyn on 19/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <UIKit/UIKit.h>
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
    NSNumber *_points;
    NSNumber *_comments;
    NSDate *_contentCreatedAt;
    NSDate *_createdAt;
    NSDate *_updatedAt;
    NSString *_videoLarge;
    NSString *_video;
    NSNumber *_videoLargeHeight;
    NSNumber *_videoLargeWidth;
    NSNumber *_videoHeight;
    NSNumber *_videoWidth;
    NSNumber *_imageLargeHeight;
    NSNumber *_imageLargeWidth;
    NSNumber *_imageSmallHeight;
    NSNumber *_imageSmallWidth;
    NSNumber *_imageHeight;
    NSNumber *_imageWidth;
    NSString *_urlExt;
    NSString *_urlIn;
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

@synthesize urlExt = _urlExt;
@synthesize urlIn = _urlIn;

- (id)initWithJSON:(NSDictionary *)json {
    self = [super init];
    _itemId = [json objectForKey:@"id"];
    _author = [json objectForKey:@"author"];
    _authorImage = [json objectForKey:@"author_image"];
    _authorImageLarge = [json objectForKey:@"author_image_large"];
    _image = [json objectForKey:@"image"];
    _imageWidth = [json objectForKey:@"image_width"];
    _imageHeight = [json objectForKey:@"image_height"];
    _imageSmall = [json objectForKey:@"image_small"];
    _imageSmallWidth = [json objectForKey:@"image_small_width"];
    _imageSmallHeight = [json objectForKey:@"image_small_height"];
    _imageLarge = [json objectForKey:@"image_large"];
    _imageLargeWidth = [json objectForKey:@"image_large_width"];
    _imageLargeHeight = [json objectForKey:@"image_large_height"];
    _video = [json objectForKey:@"video"];
    _videoWidth = [json objectForKey:@"video_width"];
    _videoHeight = [json objectForKey:@"video_height"];
    _videoLarge = [json objectForKey:@"video_large"];
    _videoLargeWidth = [json objectForKey:@"video_large_width"];
    _videoLargeHeight = [json objectForKey:@"video_large_height"];
    _itemType = [json objectForKey:@"item_type"];
    _mediaType = [json objectForKey:@"media_type"];
    _service = [json objectForKey:@"service"];
    _title = [json objectForKey:@"title"];
    _description = [json objectForKey:@"description"];
    _url = [json objectForKey:@"url"];
    _urlIn = [json objectForKey:@"url_in"];
    _urlExt = [json objectForKey:@"url_ext"];
    _points = [json objectForKey:@"points"];
    _comments = [json objectForKey:@"comments"];
    _tags = [json objectForKey:@"tags"];
    _locationName = [json objectForKey:@"location_name"];
    _createdAt = [DateParser dateFromString:[json objectForKey:@"created_at"]];
    _updatedAt = [DateParser dateFromString:[json objectForKey:@"updated_at"]];

    if ([json objectForKey:@"lat"] != nil) {
        _lat = [[json objectForKey:@"lat"] floatValue];
    }
    if ([json objectForKey:@"lon"] != nil) {
        _lat = [[json objectForKey:@"lon"] floatValue];
    }

    return self;
}

+ (Item *)fromJSON:(NSDictionary *)j {
    return [[Item alloc] initWithJSON:j];
}

@end