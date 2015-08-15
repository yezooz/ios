//
//  RightMenuViewController.h
//  EpicGlue
//
//  Created by Infoenum02 on 16/07/15.
//  Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface RightMenuViewController : UIViewController <UITableViewDataSource, UITableViewDelegate>

@property (nonatomic) NSArray *subscriptions;

- (void)setNotifications;

@end
