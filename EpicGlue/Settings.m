//
// Created by Marek Mikuliszyn on 10/07/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <UIKit/UIKit.h>
#import <CocoaLumberjack/DDLogMacros.h>
#import <CocoaLumberjack/DDLegacyMacros.h>
#import "Settings.h"
#import "Constants.h"

int ddLogLevel =
#ifdef DEBUG
    LOG_LEVEL_VERBOSE;
#else
    LOG_LEVEL_ERROR;
#endif

@implementation Settings {

}
+ (UIColor *)colorForServiceName:(NSString *)name {
    if ([name isEqualToString:HackerNews]) {
        return [UIColor colorWithRed:(246.0 / 255.0) green:(132.0 / 255.0) blue:(35.0 / 255.0) alpha:1.0];
    }
    else if ([name isEqualToString:Twitter]) {
        return [UIColor colorWithRed:(42.0 / 255.0) green:(169.0 / 255.0) blue:(224.0 / 255.0) alpha:1.0];
    }
    else if ([name isEqualToString:Instagram]) {
        return [UIColor colorWithRed:(97.0 / 255.0) green:(48.0 / 255.0) blue:(35.0 / 255.0) alpha:1.0];
    }
    else if ([name isEqualToString:ProductHunt]) {
        return [UIColor colorWithRed:(214.0 / 255.0) green:(87.0 / 255.0) blue:(61.0 / 255.0) alpha:1.0];
    }
    else if ([name isEqualToString:Kickstarter]) {
        return [UIColor colorWithRed:(123.0 / 255.0) green:(194.0 / 255.0) blue:(66.0 / 255.0) alpha:1.0];
    }

    return [UIColor whiteColor];
}

@end