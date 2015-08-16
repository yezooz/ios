//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "Source.h"
#import "Service.h"


@implementation Source {

@private
    Service *_service;
    NSString *_name;
    NSString *_description;
    BOOL _isPerUser;
    BOOL _isActive;
    NSString *_sourceId;
    NSString *_valueFieldName;
    NSString *_filter;
    NSString *_filterFieldName;
    NSString *_value;
    BOOL _isPublic;
}
@synthesize service = _service;
@synthesize name = _name;
@synthesize description = _description;
@synthesize isPerUser = _isPerUser;
@synthesize isActive = _isActive;

@synthesize sourceId = _sourceId;

@synthesize valueFieldName = _valueFieldName;
@synthesize filter = _filter;
@synthesize filterFieldName = _filterFieldName;
@synthesize value = _value;
@synthesize isPublic = _isPublic;

- (id)initWithJSON:(NSDictionary *)json {
    self = [super init];
    _sourceId = [json objectForKey:@"id"];
    _service = [Service fromJSON:[json objectForKey:@"service"]];
    _name = [json objectForKey:@"name"];
    _description = [json objectForKey:@"description"];
    _filter = [json objectForKey:@"filter"];
    _filterFieldName = [json objectForKey:@"filter_field_name"];
    _value = [json objectForKey:@"value"];
    _valueFieldName = [json objectForKey:@"value_field_name"];
    _isPerUser = (BOOL) [json objectForKey:@"is_per_user"];
    _isActive = (BOOL) [json objectForKey:@"is_active"];
    _isPublic = (BOOL) [json objectForKey:@"is_public"];

    return self;
}

+ (Source *)fromJSON:(NSDictionary *)json {
    return [[Source alloc] initWithJSON:json];
}

@end