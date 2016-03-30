//
// Created by Marek Mikuliszyn on 19/08/15.
// Copyright (c) 2015-16 OnlyEpicApps. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "HUDNotification.h"
#import "MBProgressHUD.h"


@interface HUDNotification ()
@property (nonatomic) UIWindow *window;
@property (atomic) NSInteger inProgress;
@end

@implementation HUDNotification

+ (instancetype)instance {
    static HUDNotification *_instance = nil;
    static dispatch_once_t once;

    dispatch_once(&once, ^{
        _instance = [[self alloc] init];
        _instance.window = [[[UIApplication sharedApplication] windows] lastObject];
        _instance.inProgress = 0;
    });

    return _instance;
}

- (void)display {
    if (self.inProgress == 0) {
        [MBProgressHUD showHUDAddedTo:self.window animated:YES];
    }
    self.inProgress++;
}

- (void)displayMessage:(NSString *)msg {
    if (self.inProgress == 0) {
        MBProgressHUD *hud = [MBProgressHUD showHUDAddedTo:self.window animated:YES];
        hud.labelText = msg;
        hud.labelText = msg;
        [hud show:YES];
    }

    self.inProgress++;
}

- (void)hide {
    self.inProgress--;

    if (self.inProgress == 0) {
        [MBProgressHUD hideHUDForView:self.window animated:YES];
    }
}

@end