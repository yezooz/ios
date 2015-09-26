//
// Created by Marek Mikuliszyn on 10/07/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <UIKit/UIKit.h>
#import <CocoaLumberjack/DDLogMacros.h>
#import <CocoaLumberjack/DDLegacyMacros.h>
#import "Settings.h"

int ddLogLevel =
#ifdef DEBUG
        LOG_LEVEL_VERBOSE;
#else
LOG_LEVEL_ERROR;
#endif

@implementation Settings {

}
+ (UIColor *)colorForServiceName:(NSString *)name {
    NSDictionary *colors = @{
            Instagram : [UIColor colorWithRed:(CGFloat) (97.0 / 255.0) green:(CGFloat) (48.0 / 255.0) blue:(CGFloat) (35.0 / 255.0) alpha:1.0],
            HackerNews : [UIColor colorWithRed:(CGFloat) (246.0 / 255.0) green:(CGFloat) (132.0 / 255.0) blue:(CGFloat) (35.0 / 255.0) alpha:1.0],
            Twitter : [UIColor colorWithRed:(CGFloat) (42.0 / 255.0) green:(CGFloat) (169.0 / 255.0) blue:(CGFloat) (224.0 / 255.0) alpha:1.0],
            ProductHunt : [UIColor colorWithRed:(CGFloat) (214.0 / 255.0) green:(CGFloat) (87.0 / 255.0) blue:(CGFloat) (61.0 / 255.0) alpha:1.0],
            Kickstarter : [UIColor colorWithRed:(CGFloat) (123.0 / 255.0) green:(CGFloat) (194.0 / 255.0) blue:(CGFloat) (66.0 / 255.0) alpha:1.0],
            Reddit : [UIColor colorWithRed:(CGFloat) (0.0 / 255.0) green:(CGFloat) (0.0 / 255.0) blue:(CGFloat) (0.0 / 255.0) alpha:1.0]
    };

    if (colors[name] != nil) {
        return colors[name];
    }

    return [UIColor whiteColor];
}

@end