//
// Created by Marek Mikuliszyn on 10/07/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "Settings.h"
#import "DDLogMacros.h"
#import "ItemColors.h"

int ddLogLevel =
#ifdef DEBUG
        DDLogFlagVerbose;
#else
DDLogFlagError;
#endif

@implementation Settings
{

}

+ (ItemColors *) colorForServiceName:(NSString *)name
{
    NSDictionary *colors = @{
            Instagram : [UIColor colorWithRed:(CGFloat) (18.0 / 255.0) green:(CGFloat) (86.0 / 255.0) blue:(CGFloat) (136.0 / 255.0) alpha:1.0],
            HackerNews : [UIColor colorWithRed:(CGFloat) (255.0 / 255.0) green:(CGFloat) (102.0 / 255.0) blue:(CGFloat) (0.0 / 255.0) alpha:1.0],
            Twitter : [UIColor colorWithRed:(CGFloat) (29.0 / 255.0) green:(CGFloat) (161.0 / 255.0) blue:(CGFloat) (242.0 / 255.0) alpha:1.0],
            ProductHunt : [UIColor colorWithRed:(CGFloat) (255.0 / 255.0) green:(CGFloat) (85.0 / 255.0) blue:(CGFloat) (47.0 / 255.0) alpha:1.0],
            Kickstarter : [UIColor colorWithRed:(CGFloat) (43.0 / 255.0) green:(CGFloat) (222.0 / 255.0) blue:(CGFloat) (115.0 / 255.0) alpha:1.0],
            Reddit : [UIColor colorWithRed:(CGFloat) (255.0 / 255.0) green:(CGFloat) (69.0 / 255.0) blue:(CGFloat) (0.0 / 255.0) alpha:1.0],
            Facebook : [UIColor colorWithRed:(CGFloat) (59.0 / 255.0) green:(CGFloat) (89.0 / 255.0) blue:(CGFloat) (153.0 / 255.0) alpha:1.0],
            YouTube : [UIColor colorWithRed:(CGFloat) (230.0 / 255.0) green:(CGFloat) (33.0 / 255.0) blue:(CGFloat) (23.0 / 255.0) alpha:1.0],
            Tumblr : [UIColor colorWithRed:(CGFloat) (54.0 / 255.0) green:(CGFloat) (70.0 / 255.0) blue:(CGFloat) (93.0 / 255.0) alpha:1.0],
            RSS : [UIColor colorWithRed:(CGFloat) (255.0 / 255.0) green:(CGFloat) (162.0 / 255.0) blue:(CGFloat) (0.0 / 255.0) alpha:1.0]
    };

    UIColor *baseColor = [UIColor whiteColor];
    if (colors[name] != nil)
    {
        baseColor = colors[name];
    }
    
    ItemColors *itemColors = [[ItemColors alloc] init];
    itemColors.background = [baseColor colorWithAlphaComponent:0.1];
    itemColors.detailsBackground = [baseColor colorWithAlphaComponent:0.75];
    itemColors.buttonNormal = [baseColor colorWithAlphaComponent:1.0];
    itemColors.buttonActive = [baseColor colorWithAlphaComponent:1.0];

    return itemColors;
}

@end