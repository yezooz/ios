//
//  RightMenuViewController.m
//  EpicGlue
//
//  Created by Infoenum02 on 16/07/15.
//  Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "RightMenuViewController.h"
#import "RightMenuViewCell.h"
#import "ECSlidingViewController.h"
#import "UIViewController+ECSlidingViewController.h"
@interface RightMenuViewController ()
{
    NSArray *arrayList;
    IBOutlet UIView *headerView;
}

@property(strong, nonatomic) IBOutlet UIImageView *imageAvatar;
@property(strong, nonatomic) IBOutlet UILabel *labelUsername;
@property(strong, nonatomic) IBOutlet UILabel *labelCurrentPlan;
@property(strong, nonatomic) IBOutlet UILabel *labelPlanDescription;

@property(strong, nonatomic) IBOutlet UIButton *buutonUpgrade;
@property(strong, nonatomic) IBOutlet UITableView *tableView;

@end

@implementation RightMenuViewController

#pragma mark - ViewLifeCycle

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    arrayList = @[@"Twitter", @"Twitter nick 1", @"Twitter nick 2 ", @"Instagram nick "];
}


- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];

}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
}

#pragma mark - UITableView Data Source

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 1;
}

//// HeaderViw
//- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
//    switch (section) {
//        case 0:
//            return headerView;
//            break;
//
//        default:
//            return nil;
//            break;
//    }
//}

//- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section{
//    return 40;
//}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return arrayList.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {

    RightMenuViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"RightMenuViewCell"];
    cell.textLabel.text = [arrayList objectAtIndex:indexPath.row];
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    return cell;
}

-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
    [self.slidingViewController resetTopViewAnimated:YES];
}

//FooterView
//- (UIView *)tableView:(UITableView *)tableView viewForFooterInSection:(NSInteger)section {
//
//    UIView *footerView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, tableView.frame.size.width, 40)];
//    {
//        UILabel *footerLabel = [[UILabel alloc] init];
//        footerLabel.frame = CGRectMake(20, 5, tableView.frame.size.width - 10, 40);
//        footerLabel.text = @"Suggested";
//        footerLabel.textColor = [UIColor colorWithRed:0.090 green:0.227 blue:0.337 alpha:1.000];
//        [footerView addSubview:footerLabel];
//    }
//
//    return footerView;
//}
//
//- (CGFloat)tableView:(UITableView *)tableView heightForFooterInSection:(NSInteger)section {
//    return 40;
//}

#pragma mark - Actions

- (IBAction)buttonUpgrade:(UIButton *)sender
{
    [self.slidingViewController resetTopViewAnimated:YES];

}

- (IBAction)SubscribeButton:(UIButton *)sender {

}

@end
