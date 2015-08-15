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

+ (Service *)fromJSON:(NSDictionary *)json {
    Service *s = [[Service alloc] init];
    s.category = [ServiceCategory fromJSON:[json objectForKey:@"category"]];
    s.serviceId = [json objectForKey:@"id"];
    s.shortName = [json objectForKey:@"short_name"];
    s.description = [json objectForKey:@"description"];

    return s;
}

@end