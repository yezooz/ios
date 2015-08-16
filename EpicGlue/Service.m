//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <objc/runtime.h>
#import "Service.h"


@implementation Service {

@private
    NSString *_serviceId;
    NSString *_shortName;
    NSString *_description;
    ServiceCategory *_category;
}

@synthesize serviceId = _serviceId;
@synthesize shortName = _shortName;
@synthesize description = _description;
@synthesize category = _category;

- (id)initWithJSON:(NSDictionary *)json {
    self = [super init];
    _category = [ServiceCategory fromJSON:[json objectForKey:@"category"]];
    _serviceId = [json objectForKey:@"id"];
    _shortName = [json objectForKey:@"short_name"];
    _description = [json objectForKey:@"description"];
    
    return self;
}

+ (Service *)fromJSON:(NSDictionary *)json {
    return [[Service alloc] initWithJSON:json];
}

@end