//
// Created by Marek Mikuliszyn on 19/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "Item.h"
#import "DateParser.h"
#import "Media.h"

@implementation Item
{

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
    NSArray *_subs;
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

@synthesize subs = _subs;

- (id) initWithJSON:(NSDictionary *)json
{
    self = [super init];
    _itemId = json[@"id"];
    _author = json[@"author"];
    _itemType = json[@"item_type"];
    _mediaType = json[@"media_type"];
    _service = [json[@"service"] objectForKey:@"short_name"];
    _title = json[@"title"];
    _description = json[@"description"];
    _url = json[@"url"];
    _urlIn = json[@"url_in"];
    _urlExt = json[@"url_ext"];
    _points = json[@"point"];
    _comments = json[@"comments"];
    _tags = json[@"tags"];
    _subs = json[@"subs"];
    _isRead = [json[@"is_read"] boolValue];
    _hasPin = [json[@"is_pinned"] boolValue];
    _locationName = json[@"location_name"];
    _createdAt = [DateParser dateFromString:json[@"created_at"]];
    _updatedAt = [DateParser dateFromString:json[@"updated_at"]];

    if (json[@"media"] != nil)
    {
        _media = [Media fromJSON:json[@"media"]];
    }

    if (json[@"author_media"] != nil)
    {
        _authorMedia = [Media fromJSON:json[@"author_media"]];
    }

    if (json[@"lat"] != nil)
    {
        _lat = [json[@"lat"] floatValue];
    }
    if (json[@"lon"] != nil)
    {
        _lat = [json[@"lon"] floatValue];
    }

    return self;
}

+ (Item *) fromJSON:(NSDictionary *)j
{
    return [[Item alloc] initWithJSON:j];
}

- (NSString *) getSourceDescription
{
    return @"Some Source Description";
}


@end