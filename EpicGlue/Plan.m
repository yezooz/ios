//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "Plan.h"


@implementation Plan {

@private
    NSString *_name;
    NSString *_shortName;
    NSString *_description;
    NSNumber *_ttl;
    NSString *_ttlDescription;
    NSNumber *_price;
}
@synthesize name = _name;
@synthesize shortName = _shortName;
@synthesize description = _description;
@synthesize ttl = _ttl;
@synthesize ttlDescription = _ttlDescription;
@synthesize price = _price;

- (id)initWithJSON:(NSDictionary *)json {
    self = [super init];

    _name = json[@"name"];
    _shortName = json[@"short_name"];
//    _description = json[@"description"];
    _description = @"Short description of current plan. What it means and why you should upgrade.";
    _ttl = json[@"ttl"];
    _ttlDescription = json[@"ttl_description"];
    _price = json[@"price"];

    return self;
}

+ (Plan *)fromJSON:(NSDictionary *)json {
    return [[Plan alloc] initWithJSON:json];
}

@end