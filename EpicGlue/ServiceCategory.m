//
// Created by Marek Mikuliszyn on 02/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "ServiceCategory.h"


@implementation ServiceCategory {

@private
    NSString *_name;
}
@synthesize name = _name;

+ (ServiceCategory *)fromJSON:(NSDictionary *)json {
    ServiceCategory *cat = [[ServiceCategory alloc] init];
    cat.name = [json objectForKey:@"name"];

    return cat;
}

@end