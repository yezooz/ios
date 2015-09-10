//
// Created by Marek Mikuliszyn on 02/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Kiwi/KWValue.h>
#import "ServiceCategory.h"


@implementation ServiceCategory {

@private
    NSString *_name;
    NSString *_icon;
    NSInteger *_categoryId;
}
@synthesize name = _name;

@synthesize categoryId = _categoryId;

- (id)initWithJSON:(NSDictionary *)json {
    self = [super init];
    _categoryId = [[json objectForKey:@"id"] integerValue];
    _name = [json objectForKey:@"name"];
    _icon = [json objectForKey:@"icon"];

    return self;
}

+ (ServiceCategory *)fromJSON:(NSDictionary *)json {
    return [[ServiceCategory alloc] initWithJSON:json];
}

@end