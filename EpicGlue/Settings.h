// App settings
//
// Created by Marek Mikuliszyn on 10/07/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "Constants.h"

@class UIColor;
@class ItemColors;

extern int ddLogLevel;

@interface Settings : NSObject

+ (ItemColors *) colorForServiceName:(NSString *)name;

@end