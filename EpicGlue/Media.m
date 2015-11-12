//
// Created by Marek Mikuliszyn on 10/09/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "Media.h"
#import "Image.h"
#import "Video.h"
#import "Constants.h"


@implementation Media
{

@private
    NSArray *_images;
    NSArray *_videos;
}
@synthesize images = _images;

- (id) initWithJSON:(NSDictionary *)json
{
    self = [super init];

    NSMutableArray *images = [NSMutableArray array];
    for (NSDictionary *image in json[@"images"])
    {
        [images addObject:[Image fromJSON:image]];
    }
    _images = images;

    NSMutableArray *videos = [NSMutableArray array];
    for (NSDictionary *video in json[@"videos"])
    {
        [videos addObject:[Video fromJSON:video]];
    }
    _videos = videos;

    return self;
}

+ (Media *) fromJSON:(NSDictionary *)j
{
    return [[Media alloc] initWithJSON:j];
}

- (int) numberOfImages
{
    return [self.images count];
}

- (int) numberOfVideos
{
    return [self.videos count];
}

- (Image *) largeImage
{
    for (Image *img in self.images)
    {
        if ([img.sizeName isEqualToString:SizeNameLarge])
        {
            return img;
        }
    }

    return [self mediumImage];
}

- (Image *) mediumImage
{
    for (Image *img in self.images)
    {
        if ([img.sizeName isEqualToString:SizeNameMedium])
        {
            return img;
        }
    }

    return [self smallImage];
}

- (Image *) smallImage
{
    for (Image *img in self.images)
    {
        if ([img.sizeName isEqualToString:SizeNameSmall])
        {
            return img;
        }
    }

    return nil;
}

- (Video *) largeVideo
{
    for (Video *vid in self.videos)
    {
        if ([vid.sizeName isEqualToString:SizeNameLarge])
        {
            return vid;
        }
    }

    return [self mediumVideo];
}

- (Video *) mediumVideo
{
    for (Video *vid in self.videos)
    {
        if ([vid.sizeName isEqualToString:SizeNameMedium])
        {
            return vid;
        }
    }

    return [self smallVideo];
}

- (Video *) smallVideo
{
    for (Video *vid in self.videos)
    {
        if ([vid.sizeName isEqualToString:SizeNameSmall])
        {
            return vid;
        }
    }

    return nil;
}


@end