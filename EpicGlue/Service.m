//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <objc/runtime.h>
#import <Kiwi/KWValue.h>
#import "Service.h"
#import "Source.h"
#import "SubscriptionList.h"


@implementation Service {

@private
    NSInteger *_serviceId;
    ServiceCategory *_category;
    NSArray *_sources;
    NSString *_shortName;
    NSString *_name;
    NSString *_description;
    NSString *_icon;
    NSArray *_subscriptions;
}

@synthesize serviceId = _serviceId;
@synthesize shortName = _shortName;
@synthesize description = _description;
@synthesize category = _category;

@synthesize sources = _sources;
@synthesize name = _name;
@synthesize icon = _icon;

- (id)initWithJSON:(NSDictionary *)json {
    self = [super init];
    _category = [ServiceCategory fromJSON:[json objectForKey:@"category"]];
    _serviceId = [[json objectForKey:@"id"] integerValue];
    _shortName = [json objectForKey:@"short_name"];
    _name = [json objectForKey:@"name"];
    _description = [json objectForKey:@"description"];
    _icon = [json objectForKey:@"icon"];

    NSMutableArray *sources = [NSMutableArray array];
    for (NSDictionary *serviceJSON in [json objectForKey:@"sources"]) {
        Source *source = [Source fromJSON:serviceJSON];
        [sources addObject:source];
    }
    _sources = sources;

    return self;
}

+ (Service *)fromJSON:(NSDictionary *)json {
    return [[Service alloc] initWithJSON:json];
}

@end