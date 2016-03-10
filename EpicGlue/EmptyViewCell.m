//
//  EmptyViewCell.m
//  EpicGlue
//
//  Created by Infoenum02 on 28/02/16.
//  Copyright © 2016 Only Epic Apps. All rights reserved.
//

#import "EmptyViewCell.h"

@implementation EmptyViewCell {
    __weak IBOutlet UILabel *labelName;
    __weak IBOutlet UILabel *labelSuscription;

}
- (void)awakeFromNib {
    // Initialization code

    self.buttonAdd.layer.cornerRadius = self.buttonAdd.frame.size.width / 2;
    self.buttonAdd.layer.masksToBounds = YES;
    labelName.text = [NSString stringWithFormat:NSLocalizedString(@"HI,\n", @"HI,\n")];
    labelSuscription.text = [NSString stringWithFormat:NSLocalizedString(@"ADD YOUR FIRST\nSUBSCRIPTION", @"ADD YOUR FIRST\nSUBSCRIPTION")];
}

- (IBAction)buttonAddSubscription:(UIButton *)sender {
    if (self.delegate != nil && [self.delegate respondsToSelector:@selector(clickedAddSbusription:)]) {
        [self.delegate clickedAddSbusription:self];
    }
}

@end
