//
// Created by Marek Mikuliszyn on 19/08/15.
// Copyright (c) 2015-16 OnlyEpicApps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "Notification.h"

@class UIView;
@class MBProgressHUD;


@interface HUDNotification : NSObject <Notification>

@property(nonatomic) UIView *view;
@property(nonatomic) MBProgressHUD *hud;

- (HUDNotification *)initWithView:(UIView *)view;

@end