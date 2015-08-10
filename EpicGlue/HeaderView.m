//
//  HeaderView.m
//  EpicGlue
//
//  Created by Infoenum02 on 08/08/15.
//  Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "HeaderView.h"

@implementation HeaderView

/*
// Only override drawRect: if you perform custom drawing.
// An empty implementation adversely affects performance during animation.
- (void)drawRect:(CGRect)rect {
    // Drawing code
}
*/
- (IBAction)buttonArrowCollapse:(UIButton *)sender
{
    if (self.delegate != nil &&[self.delegate respondsToSelector:@selector(clickedCollapsedButton:)])
    {
        [self.delegate clickedCollapsedButton:self.buttonExpand];
    }
}

@end
