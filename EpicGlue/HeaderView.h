//
//  HeaderView.h
//  EpicGlue
//
//  Created by Infoenum02 on 08/08/15.
//  Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <UIKit/UIKit.h>

@class HeaderView;

@protocol HeaderViewDelegate <NSObject>

@end

@interface HeaderView : UITableViewHeaderFooterView
@property(strong, nonatomic) IBOutlet UILabel *labelName;
@property(strong, nonatomic) IBOutlet UIButton *buttonExpand;
@property(strong, nonatomic) IBOutlet UIView *innerHeaderView;
@property(strong, nonatomic) IBOutlet UIImageView *ImageViewIcon;
@property (strong, nonatomic) IBOutlet UIView *colorView;

@property(strong, nonatomic) IBOutlet UILabel *labelCount;
@property(unsafe_unretained) id <HeaderViewDelegate> delegate;

@end
