//
//  SourcesViewCell.h
//  EpicGlue
//
//  Created by IEMacBook01 on 08/10/15.
//  Copyright (c) 2015-16 OnlyEpicApps. All rights reserved.
//

#import <UIKit/UIKit.h>

@class SourcesViewCell;

@protocol SourcesViewCellDelegate <NSObject>

- (void)clickedAddButton:(SourcesViewCell *)cell button:(UIButton *)addButton;

@end

@interface SourcesViewCell : UITableViewCell

@property(strong, nonatomic) IBOutlet UIButton *buttonAdd;

@property(strong, nonatomic) IBOutlet UILabel *labelSources;

@property(unsafe_unretained) id <SourcesViewCellDelegate> delegate;

@end
