//
//  PlanCollectionViewCell.m
//  EpicGlue
//
//  Created by InfoEnum01 on 02/03/16.
//  Copyright © 2016 Only Epic Apps. All rights reserved.
//

#import "PlanCollectionViewCell.h"
#import "UserManager.h"

@implementation PlanCollectionViewCell

- (void)awakeFromNib {
    self.buttonChoose.layer.masksToBounds = YES;
    self.buttonChoose.layer.cornerRadius = self.buttonChoose.frame.size.height / 2;

    self.viewBasePlan.layer.masksToBounds = YES;
    self.viewBasePlan.layer.cornerRadius = 15;
}

- (IBAction)buttonChooseAction:(id)sender {
    NSDictionary *plan = [[UserManager instance] getPlans][(NSUInteger) self.buttonChoose.tag];

    NSLog(@"Pay for plan %@", plan[@"name"]);

    [[UserManager instance] payForPlan:(NSUInteger) self.buttonChoose.tag];
}

@end
