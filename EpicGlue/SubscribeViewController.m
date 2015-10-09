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


#pragma mark - Table view data source

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return subscriptionListData.count;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    
//  Service  *serviceObject=[subscriptionListData serviceAtIndex:section];
//    return serviceObject.sources.count;
    return 6;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {

    Service  *serviceObject=[subscriptionListData serviceAtIndex:indexPath.row];

    if (indexPath.row  %2)
    {
        SourcesViewCell *sourceCell = [tableView dequeueReusableCellWithIdentifier:NSStringFromClass([SourcesViewCell class]) forIndexPath:indexPath];
        
        sourceCell.labelSources.text=serviceObject.name;
//        sourceCell.labelExtraValue.text=@"Extra Value for sources 3";
        return sourceCell;
    }
    else
    {
    SubscribeViewCell *subscriptionCell=[tableView dequeueReusableCellWithIdentifier:NSStringFromClass([SubscribeViewCell class]) forIndexPath:indexPath];
    subscriptionCell.labelSubscription.text=serviceObject.name;
    return subscriptionCell;
    }
}


@end
