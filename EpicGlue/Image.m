//
// Created by Marek Mikuliszyn on 10/09/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "Image.h"


@implementation Image {

@private
    NSString *_sizeName;
    NSString *_URL;
    NSNumber *_width;
    NSNumber *_height;
}
@synthesize URL = _URL;
@synthesize width = _width;
@synthesize height = _height;
@synthesize sizeName = _sizeName;

- (id)initWithJSON:(NSDictionary *)json {
    self = [super init];

    _sizeName = [json objectForKey:@"size_name"];
    _URL = [json objectForKey:@"url"];
    _width = [json objectForKey:@"width"];
    _height = [json objectForKey:@"height"];

    return self;
}

+ (Image *)fromJSON:(NSDictionary *)j {
    return [[Image alloc] initWithJSON:j];
}

@end