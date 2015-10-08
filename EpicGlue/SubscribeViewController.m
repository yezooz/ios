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


@interface SubscribeViewController ()

@end

@implementation SubscribeViewController

- (void)viewDidLoad{
    [super viewDidLoad];
    SubscriptionList *subscriptionList=[[SubscriptionManager instance] everythingList];
    
    NSLog(@"- %@",subscriptionList);
}

- (IBAction)buttonDoneAction:(id)sender {
    [self.navigationController dismissViewControllerAnimated:YES completion:nil];
}


#pragma mark - Table view data source

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return 4;
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    if (indexPath.row  %2)
    {
        SourcesViewCell *sourceCell = [tableView dequeueReusableCellWithIdentifier:NSStringFromClass([SourcesViewCell class]) forIndexPath:indexPath];
        sourceCell.labelSources.text=@"Sources";
        sourceCell.labelExtraValue.text=@"Extra Value for sources 3";
        return sourceCell;

    }
    else
    {
    SubscribeViewCell *subscriptionCell=[tableView dequeueReusableCellWithIdentifier:NSStringFromClass([SubscribeViewCell class]) forIndexPath:indexPath];
    subscriptionCell.labelSubscription.text=@"Subscription";
    return subscriptionCell;
    }
}




/*
// Override to support conditional editing of the table view.
- (BOOL)tableView:(UITableView *)tableView canEditRowAtIndexPath:(NSIndexPath *)indexPath {
    // Return NO if you do not want the specified item to be editable.
    return YES;
}
*/

/*
// Override to support editing the table view.
- (void)tableView:(UITableView *)tableView commitEditingStyle:(UITableViewCellEditingStyle)editingStyle forRowAtIndexPath:(NSIndexPath *)indexPath {
    if (editingStyle == UITableViewCellEditingStyleDelete) {
        // Delete the row from the data source
        [tableView deleteRowsAtIndexPaths:@[indexPath] withRowAnimation:UITableViewRowAnimationFade];
    } else if (editingStyle == UITableViewCellEditingStyleInsert) {
        // Create a new instance of the appropriate class, insert it into the array, and add a new row to the table view
    }   
}
*/

/*
// Override to support rearranging the table view.
- (void)tableView:(UITableView *)tableView moveRowAtIndexPath:(NSIndexPath *)fromIndexPath toIndexPath:(NSIndexPath *)toIndexPath {
}
*/

/*
// Override to support conditional rearranging of the table view.
- (BOOL)tableView:(UITableView *)tableView canMoveRowAtIndexPath:(NSIndexPath *)indexPath {
    // Return NO if you do not want the item to be re-orderable.
    return YES;
}
*/

/*
#pragma mark - Navigation

// In a storyboard-based application, you will often want to do a little preparation before navigation
- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender {
    // Get the new view controller using [segue destinationViewController].
    // Pass the selected object to the new view controller.
}
*/

@end
