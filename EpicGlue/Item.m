//
// Created by Marek Mikuliszyn on 19/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "Item.h"
#import "DateParser.h"
#import "Media.h"

@implementation Item {

@private
    NSString *_itemId;
    NSString *_author;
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
    NSString *_urlExt;
    NSString *_urlIn;
    Media *_authorMedia;
    Media *_media;
}

@synthesize itemId = _itemId;
@synthesize author = _author;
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
@synthesize urlExt = _urlExt;
@synthesize urlIn = _urlIn;
@synthesize authorMedia = _authorMedia;
@synthesize media = _media;

- (id)initWithJSON:(NSDictionary *)json {
    self = [super init];
    _itemId = [json objectForKey:@"id"];
    _author = [json objectForKey:@"author"];
    _itemType = [json objectForKey:@"item_type"];
    _mediaType = [json objectForKey:@"media_type"];
    _service = [[json objectForKey:@"service"] objectForKey:@"short_name"];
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

    if ([json objectForKey:@"media"] != nil) {
        _media = [Media fromJSON:[json objectForKey:@"media"]];
    }

    if ([json objectForKey:@"author_media"] != nil) {
        _authorMedia = [Media fromJSON:[json objectForKey:@"author_media"]];
    }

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