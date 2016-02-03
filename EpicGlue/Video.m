//
// Created by Marek Mikuliszyn on 10/09/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "Video.h"


@implementation Video
{

@private
    MediaSize _sizeName;
    NSString *_URL;
    NSNumber *_width;
    NSNumber *_height;
}
@synthesize URL = _URL;
@synthesize width = _width;
@synthesize height = _height;
@synthesize sizeName = _sizeName;

- (id) initWithJSON:(NSDictionary *)json
{
    self = [super init];

    if ([json[@"size_name"] isEqualToString:@"large"])
    {
        _sizeName = Large;
    } else if ([json[@"size_name"] isEqualToString:@"medium"])
    {
        _sizeName = Medium;
    } else
    {
        _sizeName = Small;
    }

    _URL = json[@"url"];
    _width = json[@"width"];
    _height = json[@"height"];

    return self;
}

+ (Video *) fromJSON:(NSDictionary *)j
{
    return [[Video alloc] initWithJSON:j];
}

@end