//
//  PlanCollectionViewCell.m
//  EpicGlue
//
//  Created by InfoEnum01 on 02/03/16.
//  Copyright © 2016 Only Epic Apps. All rights reserved.
//

#import "PlanCollectionViewCell.h"

@implementation PlanCollectionViewCell

- (void)awakeFromNib {
    // Initialization code
    self.buttonChoose.layer.masksToBounds = YES;
    self.buttonChoose.layer.cornerRadius = self.buttonChoose.frame.size.height/2;
    
    self.viewBasePlan.layer.masksToBounds = YES;
    self.viewBasePlan.layer.cornerRadius = 15;
}

- (IBAction)buttonChooseAction:(id)sender
{
 
    NSLog(@"ChooseButtonAction  %ld",(long)self.buttonChoose.tag);
}

@end
