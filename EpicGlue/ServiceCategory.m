//
// Created by Marek Mikuliszyn on 02/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "ServiceCategory.h"


@implementation ServiceCategory {

@private
    NSString *_name;
    NSString *_categoryId;
}
@synthesize name = _name;

@synthesize categoryId = _categoryId;

- (id)initWithJSON:(NSDictionary *)json {
    self = [super init];
    _categoryId = [json objectForKey:@"id"];
    _name = [json objectForKey:@"name"];

    return self;
}

+ (ServiceCategory *)fromJSON:(NSDictionary *)json {
    return [[ServiceCategory alloc] initWithJSON:json];
}

@end