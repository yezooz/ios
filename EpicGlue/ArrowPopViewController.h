//
//  ArrowPopViewController.h
//  EpicGlue
//
//  Created by Infoenum02 on 03/08/15.
//  Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <UIKit/UIKit.h>

@class ArrowPopViewControllerDelegate;

@protocol ArrowPopViewDelegate <NSObject>

- (void) clickedSelectedIndex:(NSInteger)index;

@end

@interface ArrowPopViewController : UITableViewController

@property(strong, nonatomic) NSArray *arrayData;
@property(unsafe_unretained) id <ArrowPopViewDelegate> delegate;
@property(assign, nonatomic) NSInteger selectedIndex;
@end
