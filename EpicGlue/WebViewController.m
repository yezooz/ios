//
//  WebViewController.m
//  EpicGlue
//
//  Created by Infoenum02 on 16/07/15.
//  Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "WebViewController.h"
#import "OTMWebView.h"
#import "OTMWebViewProgressBar.h"
#import "WYPopoverController.h"
#import "PopViewController.h"
#import "MBProgressHUD.h"

@interface WebViewController ()<OTMWebViewDelegate,WYPopoverControllerDelegate,PopViewControllerDelegate,MBProgressHUDDelegate>

{
    IBOutlet UIActivityIndicatorView *activityIndicator;
    NSString *urlStr;
    IBOutlet UIView *viewTitle;
    IBOutlet UILabel *labelTitle;
    IBOutlet UILabel *labelTitleUrl;
    WYPopoverController *popover;
    IBOutlet UIView *viewCopy;
    MBProgressHUD *hud;
    PopViewController *popOverView;
    
}
@property (strong, nonatomic) OTMWebViewProgressBar *progressBar;
@end

@implementation WebViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    viewCopy.hidden = YES;
    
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
    NSLog(@"Title- %@",_strTitle);
    labelTitleUrl.text = urlStr;
    [self.webView sizeToFit];
    self.navigationItem.titleView =viewTitle;
    [self.webView loadRequest:[NSURLRequest requestWithURL:_webUrl]];
    
    }
    // ProgressBar
    {
    UINavigationBar *navBar = self.navigationController.navigationBar;
    self.progressBar = [[OTMWebViewProgressBar alloc]init];
    CGFloat progressBarHeight = 3.0;
    self.progressBar.frame = CGRectMake(0.0, CGRectGetMaxY(navBar.bounds) - progressBarHeight, CGRectGetWidth(navBar.bounds), progressBarHeight);
    self.progressBar.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleTopMargin;
    [navBar addSubview:self.progressBar];
    }
}

#pragma mark - OTMWebViewDelegate

- (void)webViewProgressDidStart:(OTMWebView *)webView
{
}

- (void)webView:(OTMWebView *)progressTracker progressDidChange:(double)progress
{
    [self.progressBar setProgress:progress animated:YES];
}

- (void)webViewProgressDidFinish:(OTMWebView *)webView
{
    
}
- (void)webView:(OTMWebView *)webView documentTitleDidChange:(NSString *)title
{
    labelTitle.text = title;
}

- (void)popviewController
{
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

#pragma mark - Web View Delegate Method

- (void)webViewDidStartLoad:(UIWebView *)webView
{
    [activityIndicator startAnimating];
}

- (void)webViewDidFinishLoad:(UIWebView *)webView
{
    [activityIndicator stopAnimating];
}

#pragma mark - Done Actions

- (IBAction)buttonDone:(UIBarButtonItem *)sender
{
    
}
- (IBAction)buttonCancel:(UIBarButtonItem *)sender
{
    [self dismissViewControllerAnimated:YES completion:nil];

}


-(void)labelAction
{
        popOverView = [[self storyboard]instantiateViewControllerWithIdentifier:NSStringFromClass([PopViewController class])];
    popOverView.delegate = self;
    popOverView.tableData = [urlStr componentsSeparatedByString:@""];
    popOverView.preferredContentSize = CGSizeMake(self.view.frame.size.width, 40);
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
               permittedArrowDirections:WYPopoverArrowDirectionUp|WYPopoverArrowDirectionDown
                               animated:YES
                                options:WYPopoverAnimationOptionFadeWithScale];

}



@end
