//
//  UiNavigationBar+CustomNavigation.m
//  EpicGlue
//
//  Created by InfoEnum01 on 05/02/16.
//  Copyright © 2016 Only Epic Apps. All rights reserved.
//

#import "UiNavigationBar+CustomNavigation.h"

@implementation UINavigationBar (customNav)
- (CGSize)sizeThatFits:(CGSize)size
{
    CGRect screenRect = [[UIScreen mainScreen] bounds];
    CGFloat screenwidth = screenRect.size.width;
    CGSize newSize;
    if (size.height ==0)
    {
        newSize = CGSizeMake(screenwidth,140);
    }
    else
    {
        newSize = CGSizeMake(320, 45);
    }
        return newSize;
}
@end
