//
//  WebViewController.h
//  EpicGlue
//
//  Created by Infoenum02 on 16/07/15.
//  Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "NJKWebViewProgress.h"

@interface WebViewController : UIViewController <UIWebViewDelegate, NJKWebViewProgressDelegate>
@property(weak, nonatomic) IBOutlet UIWebView *webView;

@property(strong, nonatomic) NSString *strTitle;
@property(strong, nonatomic) NSURL *webUrl;
@property(strong, nonatomic) IBOutlet UIView *navView;

@property(strong, nonatomic) IBOutlet UIBarButtonItem *buttonSave;

@end
