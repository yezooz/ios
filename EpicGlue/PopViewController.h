//
//  PopViewController.h
//  EpicGlue
//
//  Created by Infoenum02 on 31/07/15.
//  Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <UIKit/UIKit.h>

@class PopViewController;

@protocol PopViewControllerDelegate <NSObject>

- (void) popviewController;

@end

@interface PopViewController : UITableViewController

@property(strong, nonatomic) IBOutlet UITableView *tablePop;
@property(strong, nonatomic) NSString *popOverUrl;
@property(strong, nonatomic) UILabel *labelUrl;
@property(unsafe_unretained) id <PopViewControllerDelegate> delegate;
@property(strong, nonatomic) NSArray *tableData;
@end
