//
//  PlanListCollectionViewController.m
//  EpicGlue
//
//  Created by InfoEnum01 on 07/03/16.
//  Copyright © 2016 Only Epic Apps. All rights reserved.
//

#import "PlanListCollectionViewController.h"
#import "PlanCollectionViewCell.h"

@interface PlanListCollectionViewController ()
{
    NSArray *planArray;
}
@end

@implementation PlanListCollectionViewController

//static NSString * const reuseIdentifier = @"Cell";

- (void)viewDidLoad {
    [super viewDidLoad];
    [self.collectionView registerNib:[UINib nibWithNibName:NSStringFromClass([PlanCollectionViewCell class]) bundle:nil] forCellWithReuseIdentifier:NSStringFromClass([PlanCollectionViewCell class])];
    
    
    planArray = @[@{@"name":@"BASIC PLAN",
                    @"price_per_month": @"$10",
                    @"benefits":@[@"Tekst opisujacy korzysci",@"Tekst opisujacy korzysci",@"Tekst opisujacy korzysci"]
                    },
                  @{@"name":@"PRO PLAN",
                    @"price_per_month": @"$20",
                    @"benefits":@[@"Tekst opisujacy korzysci",@"Tekst opisujacy korzysci",@"Tekst opisujacy korzysci"]
                    },
                  @{@"name":@"STARTER PLAN",
                    @"price_per_month": @"Free",
                    @"benefits":@[@"Tekst opisujacy korzysci",@"Tekst opisujacy korzysci",@"Tekst opisujacy korzysci"]
                    }];
}


#pragma mark <UICollectionViewDataSource>

- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1;
}


- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return [planArray count];
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath
{
     PlanCollectionViewCell *cell = (PlanCollectionViewCell *)[collectionView dequeueReusableCellWithReuseIdentifier:NSStringFromClass([PlanCollectionViewCell class]) forIndexPath:indexPath];
    
    NSDictionary *planDict = [planArray objectAtIndex:indexPath.row];
    cell.labelPlan.text =[planDict valueForKey:@"name"];
    cell.labelTime.text = @"/month";
    cell.labelPrice.text = [planDict valueForKey:@"price_per_month"];
    cell.tag = indexPath.row;
    
    NSArray *stringArray = [planDict valueForKey:@"benefits"];
    //
    
    NSTextAttachment *textAttachment = [[NSTextAttachment alloc] init];
    textAttachment.image = [UIImage imageNamed:@"CircleSmall.png"];
    
    NSAttributedString *attrStringWithImage = [NSAttributedString attributedStringWithAttachment:textAttachment];
    
    NSMutableString *benefittsString;
    NSMutableAttributedString *attributedString =[[NSMutableAttributedString alloc] initWithString:@" "];
    
    for (NSString *string in stringArray)
    {
        [attributedString appendAttributedString:attrStringWithImage];
        benefittsString = [NSMutableString stringWithFormat:@"   %@ \n ",string];
        
        NSMutableAttributedString *attributedStringTest =[[NSMutableAttributedString alloc] initWithString:benefittsString];
        [attributedString appendAttributedString:attributedStringTest];
    }
    cell.labelPlanDetail.font =[UIFont fontWithName:@"AvenirNext-Regular" size:16];
    cell.labelPlanDetail.attributedText = attributedString;
    cell.buttonChoose.tag = indexPath.row;
    return cell;
}

#pragma mark <UICollectionViewDelegate>
- (CGSize) collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath
{
    NSMutableString *stringMutable;
    NSDictionary *planDict = [planArray objectAtIndex:indexPath.row];
    NSArray *stringArray = [planDict valueForKey:@"benefits"];
    for (NSString *string in stringArray)
    {
        [stringMutable appendFormat:@"    %@ \n",string];
    }
    CGSize itemCellSize =CGSizeMake(self.view.frame.size.width, 210+35*[stringArray count]); //210 fix height and
    return itemCellSize;
}

- (IBAction)backButtonAction:(id)sender
{
    [self dismissViewControllerAnimated:YES completion:nil];
}

@end
