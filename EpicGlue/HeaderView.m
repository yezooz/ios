//
//  HeaderView.m
//  EpicGlue
//
//  Created by Infoenum02 on 08/08/15.
//  Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "HeaderView.h"

@implementation HeaderView
- (void)awakeFromNib {
    [super awakeFromNib];
    self.colorView.layer.cornerRadius = self.colorView.frame.size.height / 2;
}

@end
