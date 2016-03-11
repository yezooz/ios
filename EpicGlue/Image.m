//
// Created by Marek Mikuliszyn on 10/09/15.
// Copyright (c) 2015-16 OnlyEpicApps. All rights reserved.
//

#import "Image.h"
#import "Helpers.h"


@implementation Image {

}

- (instancetype)initWithJSON:(NSDictionary *)json {
    self = [super init];

    _sizeName = [Helpers mediaSizeByString:json[@"size_name"]];
    _URL = json[@"url"];
    _width = json[@"width"];
    _height = json[@"height"];

    return self;
}

@end