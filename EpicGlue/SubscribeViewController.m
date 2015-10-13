//
//  SubscribeViewController.m
//  EpicGlue
//
//  Created by IEMacBook01 on 08/10/15.
//  Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "SubscribeViewController.h"
#import "SourcesViewCell.h"
#import "SubscribeViewCell.h"
#import "SubscriptionManager.h"
#import "SubscriptionList.h"
#import "Service.h"
#import "Source.h"
#import "Constants.h"

#import "HeaderView.h"
#import "Subscription.h"


@interface SubscribeViewController ()
{
    SubscriptionList *subscriptionListData;
}

@end

@implementation SubscribeViewController

- (void)viewDidLoad{
    [super viewDidLoad];
    
    subscriptionListData=[[SubscriptionManager instance] everythingList];
    
    NSLog(@"- %@",subscriptionListData);
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(getSubscribeListData:) name:ServicesProcessedNotification object:nil];
    
}

- (void)getSubscribeListData:(id)sender{
    SubscriptionList *subscriptionList1=[[SubscriptionManager instance] everythingList];
    NSLog(@"- %@",subscriptionList1);
}

- (IBAction)buttonDoneAction:(id)sender {
    [self.navigationController dismissViewControllerAnimated:YES completion:nil];
}


#pragma mark - Section

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return [subscriptionListData.list count];
 }

// HeaderView
- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    
    Service *service = [subscriptionListData serviceAtIndex:section];
    
    SourcesViewCell *cell = (SourcesViewCell *) [tableView dequeueReusableCellWithIdentifier:NSStringFromClass([SourcesViewCell class])];
    
    if (service.isLocked==YES)
    {
        [cell.buttonAdd setImage:[UIImage imageNamed:@"Lock"] forState:UIControlStateNormal];
        cell.labelSources.text=service.name;
        cell.labelSources.textColor=[UIColor blueColor];
    }
    else
    {
        [cell.buttonAdd setImage:[UIImage imageNamed:@"Unlock"] forState:UIControlStateNormal];
        cell.labelSources.text = service.name;
        cell.labelSources.textColor=[UIColor blueColor];

    }
    return cell;
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    return 40;
}

#pragma mark - Cells
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {

    Service *service = [subscriptionListData serviceAtIndex:section];

    return [service.sources count];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    Service *service = [subscriptionListData serviceAtIndex:indexPath.section];
    Source *source=[service.sources objectAtIndex:indexPath.row];
    
    SourcesViewCell *cell = (SourcesViewCell *) [tableView dequeueReusableCellWithIdentifier:NSStringFromClass([SourcesViewCell class])];
    
    if (source!=nil)
    {
        if (source.isLocked==YES)
        {
            cell.labelSources.text = source.name;
            [cell.buttonAdd setImage:[UIImage imageNamed:@"Lock"] forState:UIControlStateNormal];
        }
        else
        {
            cell.labelSources.text = source.name;
            [cell.buttonAdd setImage:[UIImage imageNamed:@"add"] forState:UIControlStateNormal];
        }
    }
    else
    {
        NSLog(@"Sources nil");
    }
    
    return cell;
}


@end
