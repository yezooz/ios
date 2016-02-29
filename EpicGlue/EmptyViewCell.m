//
//  EmptyViewCell.m
//  EpicGlue
//
//  Created by Infoenum02 on 28/02/16.
//  Copyright © 2016 Only Epic Apps. All rights reserved.
//

#import "EmptyViewCell.h"

@implementation EmptyViewCell
{
    __weak IBOutlet UILabel *labelName;
    __weak IBOutlet UILabel *labelSuscription;
  
}
- (void)awakeFromNib {
    // Initialization code
    
    self.buttonAdd.layer.cornerRadius =self.buttonAdd.frame.size.width/2;
    self.buttonAdd.layer.masksToBounds = YES;
      labelName.text = [NSString stringWithFormat:@"HI,PETER \n IT WOULD BE NICE TO"];
    labelSuscription.text = [NSString stringWithFormat:@"ADD YOUR FIRST \n SUBSCRIPTION"];
}

- (IBAction)buttonAddSubscription:(UIButton *)sender {
    if (self.delegate !=nil &&[self.delegate respondsToSelector:@selector(clickedAddSbusription:)]) {
        [self.delegate clickedAddSbusription:self];
    }
}

@end
