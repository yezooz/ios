//
// Created by Marek Mikuliszyn on 19/08/15.
// Copyright (c) 2015-16 OnlyEpicApps. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "HUDNotification.h"
#import "MBProgressHUD.h"


@interface HUDNotification ()

@end

@implementation HUDNotification


- (void)display {
    UIWindow *window = [[[UIApplication sharedApplication] windows] lastObject];
    [MBProgressHUD showHUDAddedTo:window animated:YES];
}

- (void)displayMessage:(NSString *)msg {
    UIWindow *window = [[[UIApplication sharedApplication] windows] lastObject];
    MBProgressHUD *hud = [MBProgressHUD showHUDAddedTo:window animated:YES];
    hud.labelText = msg;
}

- (void)hide {
    UIWindow *window = [[[UIApplication sharedApplication] windows] lastObject];
    [MBProgressHUD hideHUDForView:window animated:YES];
}

//- (void)displayMessage:(NSString *)msg {
//    if (self.hud == nil) {
//        self.hud = [[MBProgressHUD alloc] initWithView:self.view];
//        [self.view addSubview:self.hud];
//    }
//
//    self.hud.customView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"37x-Checkmark.png"]];
//    self.hud.mode = MBProgressHUDModeCustomView;
//    self.hud.labelText = msg;
//    [self.hud show:YES];
//    [self.hud hide:YES afterDelay:2];
//}

@end