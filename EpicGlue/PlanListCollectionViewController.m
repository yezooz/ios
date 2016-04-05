//
//  PlanListCollectionViewController.m
//  EpicGlue
//
//  Created by InfoEnum01 on 07/03/16.
//  Copyright © 2016 Only Epic Apps. All rights reserved.
//

#import "PlanListCollectionViewController.h"
#import "PlanCollectionViewCell.h"

@interface PlanListCollectionViewController () {
    NSArray *planArray;
}
@end

@implementation PlanListCollectionViewController

//static NSString * const reuseIdentifier = @"Cell";

- (void)viewDidLoad {
    [super viewDidLoad];
    [self.collectionView registerNib:[UINib nibWithNibName:NSStringFromClass([PlanCollectionViewCell class]) bundle:nil] forCellWithReuseIdentifier:NSStringFromClass([PlanCollectionViewCell class])];

    planArray = @[
            @{
                    @"name" : NSLocalizedString(@"BASIC PLAN", nil),
                    @"price_per_month" : NSLocalizedString(@"$10", @"Basic Plan Price"),
                    @"benefits" : @[
                    NSLocalizedString(@"basic benefit 1", nil),
                    NSLocalizedString(@"basic benefit 2", nil),
                    NSLocalizedString(@"basic benefit 3", nil)
            ]
            }, @{
                    @"name" : NSLocalizedString(@"PRO PLAN", nil),
                    @"price_per_month" : NSLocalizedString(@"$20", @"Pro Plan Price"),
                    @"benefits" : @[
                            NSLocalizedString(@"pro benefit 1", nil),
                            NSLocalizedString(@"pro benefit 2", nil),
                            NSLocalizedString(@"pro benefit 3", nil)
                    ]
            }, @{
                    @"name" : NSLocalizedString(@"STARTER PLAN", nil),
                    @"price_per_month" : NSLocalizedString(@"Free", @"Starter Plan Price"),
                    @"benefits" : @[
                            NSLocalizedString(@"free benefit 1", nil),
                            NSLocalizedString(@"free benefit 2", nil),
                            NSLocalizedString(@"free benefit 3", nil)
                    ]
            }
    ];
}


#pragma mark <UICollectionViewDataSource>

- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return [planArray count];
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    PlanCollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:NSStringFromClass([PlanCollectionViewCell class]) forIndexPath:indexPath];

    NSDictionary *planDict = planArray[(NSUInteger) indexPath.row];
    cell.labelPlan.text = [planDict valueForKey:@"name"];
    cell.labelTime.text = @"/month";
    cell.labelPrice.text = [planDict valueForKey:@"price_per_month"];
    cell.tag = indexPath.row;

    NSArray *stringArray = [planDict valueForKey:@"benefits"];

    NSTextAttachment *textAttachment = [[NSTextAttachment alloc] init];
    textAttachment.image = [UIImage imageNamed:@"CircleSmall.png"];

    NSAttributedString *attrStringWithImage = [NSAttributedString attributedStringWithAttachment:textAttachment];

    NSMutableString *benefitsString;
    NSMutableAttributedString *attributedString = [[NSMutableAttributedString alloc] initWithString:@" "];

    for (NSString *string in stringArray) {
        [attributedString appendAttributedString:attrStringWithImage];
        benefitsString = [NSMutableString stringWithFormat:@"   %@ \n ", string];

        NSMutableAttributedString *attributedStringTest = [[NSMutableAttributedString alloc] initWithString:benefitsString];
        [attributedString appendAttributedString:attributedStringTest];
    }

    cell.labelPlanDetail.font = [UIFont fontWithName:@"AvenirNext-Regular" size:16];
    cell.labelPlanDetail.attributedText = attributedString;
    cell.buttonChoose.tag = indexPath.row;
    return cell;
}

#pragma mark <UICollectionViewDelegate>

- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath {
    NSMutableString *stringMutable;
    NSDictionary *planDict = planArray[(NSUInteger) indexPath.row];
    NSArray *stringArray = [planDict valueForKey:@"benefits"];
    for (NSString *string in stringArray) {
        [stringMutable appendFormat:@"    %@ \n", string];
    }
    CGSize itemCellSize = CGSizeMake(self.view.frame.size.width, 210 + 35 * [stringArray count]); //210 fix height and
    return itemCellSize;
}

- (IBAction)backButtonAction:(id)sender {
    [self dismissViewControllerAnimated:YES completion:nil];
}

@end
