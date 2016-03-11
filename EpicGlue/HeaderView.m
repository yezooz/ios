//
//  HeaderView.m
//  EpicGlue
//
//  Copyright (c) 2015-16 OnlyEpicApps. All rights reserved.
//

#import "HeaderView.h"

@implementation HeaderView
- (void)awakeFromNib {
    [super awakeFromNib];
    self.colorView.layer.cornerRadius = self.colorView.frame.size.height / 2;
}

@end
