//
// Created by Marek Mikuliszyn on 25/06/15.
// Copyright (c) 2015-16 OnlyEpicApps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "Model.h"


@interface Location : Model

@property(readonly) float lat;
@property(readonly) float lon;
@property(readonly) NSString *name;

@end