//
// Created by Marek Mikuliszyn on 19/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "HUDNotification.h"
#import "MBProgressHUD.h"


@implementation HUDNotification
{

@private
    UIView *_view;
}
@synthesize view = _view;

- (HUDNotification *) initWithView:(UIView *)view
{
    self = [super init];
    self.view = view;
    return self;
}

- (void) display
{
    if (self.hud == nil)
    {
        self.hud = [[MBProgressHUD alloc] initWithView:self.view];
        [self.view addSubview:self.hud];
    }
    [self.hud show:YES];
    [self.hud hide:YES afterDelay:10];
}

- (void) hide
{
    if (self.hud == nil)
    {
        [MBProgressHUD hideHUDForView:self.view animated:YES];
    } else
    {
        [self.hud hide:YES];
    }
}

- (void) displayMessage:(NSString *)msg
{
    if (self.hud == nil)
    {
        self.hud = [[MBProgressHUD alloc] initWithView:self.view];
        [self.view addSubview:self.hud];
    }

    self.hud.customView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"37x-Checkmark.png"]];
    self.hud.mode = MBProgressHUDModeCustomView;
    self.hud.labelText = msg;
    [self.hud show:YES];
    [self.hud hide:YES afterDelay:2];
}

@end