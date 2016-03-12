//
//  HeaderServiceTableViewCell.h
//  EpicGlue
//
//  Created by Marek Mikuliszyn on 12/03/16.
//  Copyright © 2016 Only Epic Apps. All rights reserved.
//

#import <UIKit/UIKit.h>

@protocol HeaderServiceTableViewDelegate <NSObject>

@end

@interface HeaderServiceTableViewCell : UITableViewHeaderFooterView
@property(strong, nonatomic) IBOutlet UILabel *labelName;
@property(strong, nonatomic) IBOutlet UIButton *buttonExpand;
@property(strong, nonatomic) IBOutlet UIView *innerHeaderView;
@property(strong, nonatomic) IBOutlet UIImageView *ImageViewIcon;
@property(strong, nonatomic) IBOutlet UIView *colorView;
@property(strong, nonatomic) IBOutlet UILabel *labelCount;

@property(unsafe_unretained) id <HeaderServiceTableViewDelegate> delegate;
@end
