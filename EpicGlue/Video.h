//
// Created by Marek Mikuliszyn on 10/09/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "Model.h"
#import "Constants.h"


@interface Video : Model

@property(readonly) MediaSize sizeName;
@property(readonly) NSString *URL;
@property(readonly) NSNumber *width;
@property(readonly) NSNumber *height;

+ (Video *) fromJSON:(NSDictionary *)j;

@end