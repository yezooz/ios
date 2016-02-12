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
            Instagram : [UIColor colorWithRed:(CGFloat) (97.0 / 255.0) green:(CGFloat) (48.0 / 255.0) blue:(CGFloat) (35.0 / 255.0) alpha:1.0],
            HackerNews : [UIColor colorWithRed:(CGFloat) (255.0 / 255.0) green:(CGFloat) (110.0 / 64.0) blue:(CGFloat) (35.0 / 255.0) alpha:1.0],
            Twitter : [UIColor colorWithRed:(CGFloat) (42.0 / 255.0) green:(CGFloat) (169.0 / 255.0) blue:(CGFloat) (224.0 / 255.0) alpha:1.0],
            ProductHunt : [UIColor colorWithRed:(CGFloat) (214.0 / 255.0) green:(CGFloat) (87.0 / 255.0) blue:(CGFloat) (61.0 / 255.0) alpha:1.0],
            Kickstarter : [UIColor colorWithRed:(CGFloat) (123.0 / 255.0) green:(CGFloat) (194.0 / 255.0) blue:(CGFloat) (66.0 / 255.0) alpha:1.0],
            Reddit : [UIColor colorWithRed:(CGFloat) (255.0 / 255.0) green:(CGFloat) (69.0 / 255.0) blue:(CGFloat) (0.0 / 255.0) alpha:1.0]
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