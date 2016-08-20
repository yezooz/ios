//
//  PlanCollectionViewCell.m
//  EpicGlue
//
//  Created by InfoEnum01 on 02/03/16.
//  Copyright © 2016 Only Epic Apps. All rights reserved.
//

#import "PlanCollectionViewCell.h"
#import "UserManager.h"
#import "Plan.h"
#import "Constants.h"
#import "Settings.h"
#import "ARAnalytics.h"

@implementation PlanCollectionViewCell

- (void)awakeFromNib
{
    self.buttonChoose.layer.masksToBounds = YES;
    self.buttonChoose.layer.cornerRadius = self.buttonChoose.frame.size.height / 2;

    self.viewBasePlan.layer.masksToBounds = YES;
    self.viewBasePlan.layer.cornerRadius = 15;
}

- (IBAction)buttonChooseAction:(id)sender
{
    Plan *plan = [[UserManager instance] getPlans][(NSUInteger) self.buttonChoose.tag];

    [ARAnalytics event:EVPurchaseStart];
    DDLogInfo(@"Pay for plan %@", plan.name);

    [[UserManager instance] payForPlan:plan];
}

@end
