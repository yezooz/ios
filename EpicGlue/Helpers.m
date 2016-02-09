//
// Created by Marek Mikuliszyn on 03/02/16.
// Copyright (c) 2016 Only Epic Apps. All rights reserved.
//

#import "Helpers.h"


@implementation Helpers
{

}

+ (MediaSize) mediaSizeByString:(NSString *)name
{
    if ([name isEqualToString:@"large"])
    {
        return Large;
    }

    if ([name isEqualToString:@"medium"])
    {
        return Medium;
    }

    if ([name isEqualToString:@"small"])
    {
        return Small;
    }

    return Unknown;
}

@end