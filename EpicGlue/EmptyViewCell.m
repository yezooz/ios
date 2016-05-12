//
//  EmptyViewCell.m
//  EpicGlue
//
//  Copyright © 2016 Only Epic Apps. All rights reserved.
//

#import "EmptyViewCell.h"
#import "CurrentSession.h"

@implementation EmptyViewCell
{
    __weak IBOutlet UILabel *labelName;
    __weak IBOutlet UILabel *labelSubscription;
}

- (void)awakeFromNib
{
    self.buttonAdd.layer.cornerRadius = self.buttonAdd.frame.size.width / 2;
    self.buttonAdd.layer.masksToBounds = YES;
}

- (void)setViewLabels
{
    if ([[CurrentSession instance] neverHadSubscription]) {
        labelName.text = [NSString stringWithFormat:NSLocalizedString(@"HI,\n", @"HI,\n")];
        labelSubscription.text = [NSString stringWithFormat:NSLocalizedString(@"ADD YOUR FIRST\nSUBSCRIPTION", @"ADD YOUR FIRST\nSUBSCRIPTION")];
    } else {
        labelName.text = [NSString stringWithFormat:NSLocalizedString(@"Waiting for items", nil)];
        labelSubscription.text = [NSString stringWithFormat:NSLocalizedString(@"ADD YOUR NEXT\nSUBSCRIPTION", nil)];
    }
}

- (IBAction)buttonAddSubscription:(UIButton *)sender
{
    if (self.delegate != nil && [self.delegate respondsToSelector:@selector(clickedAddSubscription:)]) {
        [self.delegate clickedAddSubscription:self];
    }
}

@end
