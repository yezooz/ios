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
    BOOL _allowFilter;
    BOOL _allowValue;
    BOOL _isPerUser;
    BOOL _isActive;
    NSString *_sourceId;
}
@synthesize service = _service;
@synthesize name = _name;
@synthesize description = _description;
@synthesize allowFilter = _allowFilter;
@synthesize allowValue = _allowValue;
@synthesize isPerUser = _isPerUser;
@synthesize isActive = _isActive;

@synthesize sourceId = _sourceId;

+ (Source *)fromJSON:(NSDictionary *)json {
    Source *s = [[Source alloc] init];
    s.sourceId = [json objectForKey:@"id"];
    s.service = [Service fromJSON:[json objectForKey:@"service"]];
    s.name = [json objectForKey:@"name"];
    s.description = [json objectForKey:@"description"];
    s.allowFilter = [json objectForKey:@"allow_filter"];
    s.allowValue = [json objectForKey:@"allow_filter"];
    s.isPerUser = [json objectForKey:@"is_per_user"];
    s.isActive = [json objectForKey:@"is_active"];

    return s;
}

@end