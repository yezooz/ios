//
// Created by Marek Mikuliszyn on 10/07/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>

@class UIColor;

extern NSString *const ApiServer;

extern NSString *const NewItemsNotification;
extern NSString *const NewerItemsAvailableNotification;
extern NSString *const OlderItemsAvailableNotification;
extern NSString *const ShredItemNotification;
extern NSString *const PinItemNotification;
extern NSString *const SubscriptionsProcessedNotification;
extern NSString *const ServicesProcessedNotification;

extern NSString *const Instagram;
extern NSString *const Twitter;
extern NSString *const ProductHunt;
extern NSString *const Kickstarter;
extern NSString *const HackerNews;

@interface Settings : NSObject

+ (UIColor *)colorForServiceName:(NSString *)name;

@end