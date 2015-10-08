//
//  WebViewController.m
//  EpicGlue
//
//  Created by Infoenum02 on 16/07/15.
//  Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <CocoaLumberjack/DDLogMacros.h>
#import "WebViewController.h"
#import "OTMWebViewProgressBar.h"
#import "WYPopoverController.h"
#import "PopViewController.h"
#import "MBProgressHUD.h"
#import "ArrowPopViewController.h"
#import "Constants.h"

@interface WebViewController () <OTMWebViewDelegate, WYPopoverControllerDelegate, PopViewControllerDelegate, MBProgressHUDDelegate, ArrowPopViewDelegate> {
    NSString *urlStr;
    IBOutlet UIView *viewTitle;
    IBOutlet UILabel *labelTitle;
    IBOutlet UILabel *labelTitleUrl;
    WYPopoverController *popover;
    MBProgressHUD *hud;
    PopViewController *popOverView;
    
    CGRect rectButton;


}
@property(strong, nonatomic) OTMWebViewProgressBar *progressBar;
@end

@implementation WebViewController

- (void)viewDidLoad {
    [super viewDidLoad];

    self.navView.frame = CGRectMake(0, 0, self.navigationController.navigationBar.frame.size.width, self.navView.frame.size.height);

    // Tap Gesture Method
    {
        [labelTitleUrl setUserInteractionEnabled:YES];
        UITapGestureRecognizer *labelGesture = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(labelAction)];
        [labelTitleUrl addGestureRecognizer:labelGesture];
    }
    // WebView
    {
        self.webView.delegate = self;
        urlStr = [_webUrl absoluteString];
        labelTitleUrl.text = urlStr;
        self.navigationItem.titleView = viewTitle;

        [self.webView sizeToFit];
        self.webView.scalesPageToFit = YES;
        self.webView.userAgent = UserAgent;

        [self.webView loadRequest:[NSURLRequest requestWithURL:_webUrl]];

    }
    // ProgressBar
    {
        UINavigationBar *navBar = self.navigationController.navigationBar;
        self.progressBar = [[OTMWebViewProgressBar alloc] init];
        CGFloat progressBarHeight = 3.0;
        self.progressBar.frame = CGRectMake(0.0, CGRectGetMaxY(navBar.bounds) - progressBarHeight, CGRectGetWidth(navBar.bounds), progressBarHeight);
        self.progressBar.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleTopMargin;
        [navBar addSubview:self.progressBar];
    }
    rectButton=CGRectMake(450, -30, 400, 100);
    [popover presentPopoverFromRect:rectButton
                             inView:self.view
           permittedArrowDirections:WYPopoverArrowDirectionDown | WYPopoverArrowDirectionRight
                           animated:YES
                            options:WYPopoverAnimationOptionFadeWithScale];
}

#pragma mark - OTMWebViewDelegate

- (void)webViewProgressDidStart:(OTMWebView *)webView {
}

- (void)webView:(OTMWebView *)progressTracker progressDidChange:(double)progress {
    [self.progressBar setProgress:progress animated:YES];
}

- (void)webViewProgressDidFinish:(OTMWebView *)webView {

}

- (void)webView:(OTMWebView *)webView documentTitleDidChange:(NSString *)title {
    labelTitle.text = title;
}

- (void)popviewController {
    [popover dismissPopoverAnimated:YES];
    [popOverView dismissViewControllerAnimated:YES completion:Nil];
    hud = [[MBProgressHUD alloc] initWithView:self.navigationController.view];
    [self.navigationController.view addSubview:hud];
    hud.customView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"37x-Checkmark.png"]];

    // Custom Mode
    hud.mode = MBProgressHUDModeCustomView;
    hud.delegate = self;
    hud.labelText = @"Copied";
    [hud show:YES];
    [hud hide:YES afterDelay:3];
    
    

}

#pragma mark - Orientaions Method

- (void)willRotateToInterfaceOrientation:(UIInterfaceOrientation)toInterfaceOrientation duration:(NSTimeInterval)duration {
    self.navView.frame = CGRectMake(0, 0, self.navigationController.navigationBar.frame.size.width, self.navView.frame.size.height);
}

- (void)didRotateFromInterfaceOrientation:(UIInterfaceOrientation)fromInterfaceOrientation {
    self.navView.frame = CGRectMake(0, 0, self.navigationController.navigationBar.frame.size.width, self.navView.frame.size.height);
}

#pragma mark - Done Actions

- (IBAction)buttonDone:(UIBarButtonItem *)sender {
    ArrowPopViewController *arrowpopView = (ArrowPopViewController *) [[self storyboard] instantiateViewControllerWithIdentifier:NSStringFromClass([ArrowPopViewController class])];
    arrowpopView.delegate = self;

    arrowpopView.preferredContentSize = CGSizeMake(self.view.frame.size.width, 117);
    WYPopoverTheme *theme = [WYPopoverTheme theme];
    [theme setArrowHeight:10];
    [theme setArrowBase:20];
    [theme setFillTopColor:[UIColor whiteColor]];
    [theme setFillBottomColor:[UIColor whiteColor]];
    [theme setOverlayColor:[UIColor colorWithWhite:0 alpha:0.5]];

    popover = [[WYPopoverController alloc] initWithContentViewController:arrowpopView];
    popover.delegate = self;
    popover.theme = theme;
    popover.popoverLayoutMargins = UIEdgeInsetsMake(5, 5, 5, 5);
    popover.wantsDefaultContentAppearance = NO;

    [popover presentPopoverFromBarButtonItem:self.buttonSave permittedArrowDirections:WYPopoverArrowDirectionDown animated:YES];

}

- (IBAction)buttonCancel:(UIBarButtonItem *)sender {
    [self dismissViewControllerAnimated:YES completion:nil];
}

#pragma mark - Label Action

- (void)labelAction {
    popOverView = (PopViewController *) [[self storyboard] instantiateViewControllerWithIdentifier:NSStringFromClass([PopViewController class])];

    popOverView.delegate = self;
    popOverView.tableData = [urlStr componentsSeparatedByString:@""];
    popOverView.preferredContentSize = CGSizeMake(self.view.frame.size.width, 44);
    WYPopoverTheme *theme = [WYPopoverTheme theme];
    [theme setArrowHeight:10];
    [theme setArrowBase:20];
    [theme setFillTopColor:[UIColor whiteColor]];
    [theme setFillBottomColor:[UIColor whiteColor]];
    [theme setOverlayColor:[UIColor colorWithWhite:0 alpha:0.5]];

    popover = [[WYPopoverController alloc] initWithContentViewController:popOverView];
    popover.delegate = self;
    popover.theme = theme;
    popover.popoverLayoutMargins = UIEdgeInsetsMake(5, 5, 5, 5);
    popover.wantsDefaultContentAppearance = NO;

    [popover presentPopoverFromRect:labelTitleUrl.bounds
                             inView:viewTitle
           permittedArrowDirections:WYPopoverArrowDirectionUp | WYPopoverArrowDirectionDown
                           animated:YES
                            options:WYPopoverAnimationOptionFadeWithScale];

}

#pragma mark -  ArrowPopViewController Delegate method

- (void)clickedSelectedIndex:(NSInteger)index {
    switch (index) {
        case 0:
//            DDLogInfo(@"PIN");
            break;

        case 1: {
            [[UIApplication sharedApplication] openURL:[NSURL URLWithString:urlStr]];
        }
            break;
        case 2: {
            NSArray *activityItems = @[urlStr];
            NSArray *excludeActivities = @[UIActivityTypeAssignToContact, UIActivityTypeCopyToPasteboard, UIActivityTypePostToWeibo, UIActivityTypePrint, UIActivityTypeMessage, UIActivityTypePostToFacebook, UIActivityTypePostToFlickr];

            UIActivityViewController *activityController = [[UIActivityViewController alloc] initWithActivityItems:activityItems applicationActivities:nil];
            activityController.excludedActivityTypes = excludeActivities;

            if (UI_USER_INTERFACE_IDIOM() == UIUserInterfaceIdiomPhone) {
                [self presentViewController:activityController animated:YES completion:nil];
            }
            else {
                UIPopoverController *popUp = [[UIPopoverController alloc] initWithContentViewController:activityController];
                [popUp presentPopoverFromRect:rectButton inView:self.view permittedArrowDirections:UIPopoverArrowDirectionAny animated:YES];

 
                
//                 [popUp presentPopoverFromBarButtonItem:self.buttonSave permittedArrowDirections:UIPopoverArrowDirectionDown animated:YES];
            }
        }
        default:
            break;
    }

    [popover dismissPopoverAnimated:YES];
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];

    [self.webView loadHTMLString:nil baseURL:nil];
}

@end
