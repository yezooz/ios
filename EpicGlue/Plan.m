//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015-16 OnlyEpicApps. All rights reserved.
//

#import "Plan.h"


@implementation Plan

- (instancetype)initWithJSON:(NSDictionary *)json {
    self = [super init];

    _name = json[@"name"];
    _shortName = json[@"short_name"];
    _planDescription = json[@"description"];
    _ttl = (NSInteger) json[@"ttl"];
    _ttlDescription = json[@"ttl_description"];
    _price = json[@"price"];

    return self;
}

@end