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
    _imageWidth = [[json objectForKey:@"image_width"] integerValue];
    _imageHeight = [[json objectForKey:@"image_height"] integerValue];
    _imageSmall = [json objectForKey:@"image_small"];
    _imageSmallWidth = [[json objectForKey:@"image_small_width"] integerValue];
    _imageSmallHeight = [[json objectForKey:@"image_small_height"] integerValue];
    _imageLarge = [json objectForKey:@"image_large"];
    _imageLargeWidth = [[json objectForKey:@"image_large_width"] integerValue];
    _imageLargeHeight = [[json objectForKey:@"image_large_height"] integerValue];
    _video = [json objectForKey:@"video"];
    _videoWidth = [[json objectForKey:@"video_width"] integerValue];
    _videoHeight = [[json objectForKey:@"video_height"] integerValue];
    _videoLarge = [json objectForKey:@"video_large"];
    _videoLargeWidth = [[json objectForKey:@"video_large_width"] integerValue];
    _videoLargeHeight = [[json objectForKey:@"video_large_height"] integerValue];
    _itemType = [json objectForKey:@"item_type"];
    _mediaType = [json objectForKey:@"media_type"];
    _service = [json objectForKey:@"service"];
    _title = [json objectForKey:@"title"];
    _description = [json objectForKey:@"description"];
    _url = [json objectForKey:@"url"];
    _urlIn = [json objectForKey:@"url_in"];
    _urlExt = [json objectForKey:@"url_ext"];
    _points = [[json objectForKey:@"points"] integerValue];
    _comments = [[json objectForKey:@"comments"] integerValue];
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

- (UIColor *)colorForItem {
    if ([self.service isEqualToString:@"hacker_news"]) {
        return [UIColor colorWithRed:(234.0 / 255.0) green:(95.0 / 255.0) blue:(37.0 / 255.0) alpha:1.0];
    }
    else if ([self.service isEqualToString:@"twitter"]) {
        return [UIColor colorWithRed:(119.0 / 255.0) green:(226.0 / 255.0) blue:(251.0 / 255.0) alpha:1.0];
    }
    else if ([self.service isEqualToString:@"instagram"]) {
        return [UIColor colorWithRed:(216.0 / 255.0) green:(199.0 / 255.0) blue:(181.0 / 255.0) alpha:1.0];
    }
    else if ([self.service isEqualToString:@"product_hunt"]) {
        return [UIColor colorWithRed:(119.0 / 255.0) green:(70.0 / 255.0) blue:(43.0 / 255.0) alpha:1.0];
    }
    else if ([self.service isEqualToString:@"kickstarter"]) {
        return [UIColor colorWithRed:(144.0 / 255.0) green:(194.0 / 255.0) blue:(43.0 / 255.0) alpha:1.0];
    }

    return [UIColor whiteColor];
}

@end