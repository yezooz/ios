//
// Created by Marek Mikuliszyn on 01/04/16.
// Copyright (c) 2016 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

@class ItemColors;

@interface UIColor (Service)

+ (ItemColors *)colorForServiceName:(NSString *)name;

@end