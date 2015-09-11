//
// Created by Marek Mikuliszyn on 10/09/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "Media.h"
#import "Image.h"
#import "Video.h"


@implementation Media {

@private
    NSArray *_images;
    NSArray *_videos;
}
@synthesize images = _images;

- (id)initWithJSON:(NSDictionary *)json {
    self = [super init];

    NSMutableArray *images = [NSMutableArray array];
    for (NSDictionary *image in [json objectForKey:@"images"]) {
        [images addObject:[Image fromJSON:image]];
    }
    _images = images;

    NSMutableArray *videos = [NSMutableArray array];
    for (NSDictionary *video in [json objectForKey:@"videos"]) {
        [videos addObject:[Video fromJSON:video]];
    }
    _videos = videos;

    return self;
}

+ (Media *)fromJSON:(NSDictionary *)j {
    return [[Media alloc] initWithJSON:j];
}

- (int)numberOfImages {
    return [self.images count];
}

- (int)numberOfVideos {
    return [self.videos count];
}


@end