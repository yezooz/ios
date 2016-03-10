//
//  RightMenuViewCell.m
//  EpicGlue
//
//  Created by Infoenum02 on 17/07/15.
//  Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "RightMenuViewCell.h"

@implementation RightMenuViewCell

- (void)awakeFromNib {
    [super awakeFromNib];
    self.colorView.layer.cornerRadius = self.colorView.frame.size.height / 2;
    self.colorViewOnDiscription.layer.cornerRadius = self.colorViewOnDiscription.frame.size.height / 2;
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];
}

@end
