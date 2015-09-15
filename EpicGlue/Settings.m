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
            Instagram: [UIColor colorWithRed:(97.0 / 255.0) green:(48.0 / 255.0) blue:(35.0 / 255.0) alpha:1.0],
            HackerNews: [UIColor colorWithRed:(246.0 / 255.0) green:(132.0 / 255.0) blue:(35.0 / 255.0) alpha:1.0],
            Twitter: [UIColor colorWithRed:(42.0 / 255.0) green:(169.0 / 255.0) blue:(224.0 / 255.0) alpha:1.0],
            ProductHunt: [UIColor colorWithRed:(214.0 / 255.0) green:(87.0 / 255.0) blue:(61.0 / 255.0) alpha:1.0],
            Kickstarter: [UIColor colorWithRed:(123.0 / 255.0) green:(194.0 / 255.0) blue:(66.0 / 255.0) alpha:1.0],
//            Reddit: [UIColor colorWithRed:(255.0 / 255.0) green:(69.0 / 255.0) blue:(0.0 / 255.0) alpha:1.0]
            Reddit: [UIColor colorWithRed:(0.0 / 255.0) green:(0.0 / 255.0) blue:(0.0 / 255.0) alpha:1.0]
    };

    if ([colors objectForKey:name] != nil) {
        return [colors objectForKey:name];
    }

    return [UIColor whiteColor];
}

@end