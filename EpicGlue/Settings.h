// App settings
//
// Created by Marek Mikuliszyn on 10/07/15.
// Copyright (c) 2015-16 OnlyEpicApps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "Constants.h"
#import <CocoaLumberjack/CocoaLumberjack.h>

@class UIColor;
@class ItemColors;

static const DDLogLevel ddLogLevel =
#ifdef DEBUG
        DDLogLevelAll;
#else
        DDLogLevelError;
#endif

typedef NS_ENUM(NSInteger, SubscriptionListMode) {
    SubscriptionListModeUnread,
    SubscriptionListModeGlued,
    SubscriptionListModeManage,
    SubscriptionListModeAdd
};

@interface Settings : NSObject

+ (ItemColors *)colorForServiceName:(NSString *)name;

@end