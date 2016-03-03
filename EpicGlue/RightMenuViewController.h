//
//  RightMenuViewController.h
//  EpicGlue
//
//  Created by Infoenum02 on 16/07/15.
//  Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <UIKit/UIKit.h>

@class SubscriptionList;
@class RightMenuViewController;

@protocol RightViewControllerDelegate <NSObject>

@end

@interface RightMenuViewController : UIViewController <UITableViewDataSource, UITableViewDelegate>
@property(nonatomic) BOOL selectedAll;
@property(nonatomic) NSArray *visibleServices;
@property(nonatomic, copy) NSIndexPath *selected;

@property (unsafe_unretained) id <RightViewControllerDelegate> delegate;
- (void) setNotifications;

- (void) sectionSelected:(UIGestureRecognizer *)gestureRecognizer;
+(RightMenuViewController *)RightViewControllerMethod;

@end
