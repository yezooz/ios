//
//  RightMenuViewCell.h
//  EpicGlue
//
//  Created by Infoenum02 on 17/07/15.
//  Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface RightMenuViewCell : UITableViewCell
@property(strong, nonatomic) IBOutlet UILabel *labelArrowData;
@property(strong, nonatomic) IBOutlet UIImageView *imageview;

@property(strong, nonatomic) IBOutlet UILabel *labelName;
@property(strong, nonatomic) IBOutlet UILabel *labelCount;

@property(strong, nonatomic) IBOutlet UILabel *labelDescription;
@property(strong, nonatomic) IBOutlet UIImageView *imageIcon;
@property (strong, nonatomic) IBOutlet UIView *colorView;
@property (strong, nonatomic) IBOutlet UIView *cellBackgroundView;
@property (strong, nonatomic) IBOutlet UIView *colorViewOnDiscription;

@end
