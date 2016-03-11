//
//  HeaderView.h
//  EpicGlue
//
//  Copyright (c) 2015-16 OnlyEpicApps. All rights reserved.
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
@property(strong, nonatomic) IBOutlet UIView *colorView;

@property(strong, nonatomic) IBOutlet UILabel *labelCount;
@property(unsafe_unretained) id <HeaderViewDelegate> delegate;

@end
