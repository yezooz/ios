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
#import "ServiceViewCell.h"

#import "Subscription.h"
#import "SubscribeRequest.h"
#import "UnsubscribeRequest.h"
#import "DDLogMacros.h"
#import "Settings.h"


@interface SubscribeViewController () <UIAlertViewDelegate, SourcesViewCellDelegate>
{
    SubscriptionList *subscriptionListData;
    NSMutableDictionary *dictServiceSubscriptionList;

    BOOL doSubscribe;
    BOOL doUnsubscribe;
    Source *currentSource;
    Subscription *currentSub;
}

@end

@implementation SubscribeViewController

- (void) viewDidLoad
{
    [super viewDidLoad];
    dictServiceSubscriptionList = [[NSMutableDictionary alloc] init];

    subscriptionListData = [[SubscriptionManager instance] everythingList];

    for (Service *service in subscriptionListData.list)
    {
        NSMutableArray *sourcesSubscription = [[NSMutableArray alloc] init];

        for (Source *source in service.sources)
        {
            [sourcesSubscription addObject:source];

            if (!source.valueAllowed)
            {
                continue;
            }

            for (Subscription *subscription in source.subscriptions)
            {
                [sourcesSubscription addObject:subscription];
            }
        }

        dictServiceSubscriptionList[service.serviceId] = sourcesSubscription;
    }

    [[NSNotificationCenter defaultCenter] addObserverForName:SubscriptionsProcessedNotification
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification)
                                                  {
                                                      DDLogInfo(@"%@", notification.name);

                                                      [self.tableView reloadData];
                                                  }];
}

- (IBAction)buttonDoneAction:(id)sender
{
    [self.navigationController dismissViewControllerAnimated:YES completion:nil];
}

#pragma mark - Section

- (NSInteger) numberOfSectionsInTableView:(UITableView *)tableView
{
    return subscriptionListData.count;
}

// HeaderView
- (UIView *) tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section
{
    Service *service = [subscriptionListData serviceAtIndex:section];

    ServiceViewCell *cell = (ServiceViewCell *) [tableView dequeueReusableCellWithIdentifier:NSStringFromClass([ServiceViewCell class])];

    if (service.isLocked)
    {
        [cell.buttonLockUnlock setImage:[UIImage imageNamed:@"lockCanvas"] forState:UIControlStateNormal];
        [cell.buttonLockUnlock setTintColor:[UIColor colorWithRed:(CGFloat) (25 / 255.0) green:(CGFloat) (151 / 255.0) blue:(CGFloat) (255.0 / 255.0) alpha:1.0]];

        cell.buttonLockUnlock.tag = section;
        cell.labelService.text = service.name;
    }
    else
    {
        [cell.buttonLockUnlock setImage:[UIImage imageNamed:@"unlockCanvas"] forState:UIControlStateNormal];
        [cell.buttonLockUnlock setTintColor:[UIColor orangeColor]];
        cell.labelService.text = service.name;
    }
    return cell;
}

- (CGFloat) tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section
{
    return 40;
}

#pragma mark - Cells

- (NSInteger) tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    Service *service = [subscriptionListData serviceAtIndex:section];

    NSArray *array = dictServiceSubscriptionList[service.serviceId];

    return array.count;
}

- (UITableViewCell *) tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    Service *service = [subscriptionListData serviceAtIndex:indexPath.section];

    NSArray *array = dictServiceSubscriptionList[service.serviceId];

    id object = array[(NSUInteger) indexPath.row];

    if ([object isKindOfClass:[Source class]])
    {
        SourcesViewCell *cell = (SourcesViewCell *) [tableView dequeueReusableCellWithIdentifier:NSStringFromClass([SourcesViewCell class])];
        cell.delegate = self;
        cell.buttonAdd.tag = indexPath.section;
        cell.tag = indexPath.row;
        Source *source = object;

        if (!source.valueAllowed && [source.subscriptions count] > 0)
        {
            cell.labelSources.text = source.name;
            [cell.buttonAdd setImage:[UIImage imageNamed:@"cross"] forState:UIControlStateNormal];
            [cell.buttonAdd setTintColor:[UIColor colorWithRed:(CGFloat) (25.0 / 255.0) green:(CGFloat) (151.0 / 255.0) blue:(CGFloat) (255.0 / 255.0) alpha:1.0]];
        }
        else if (source.isLocked)
        {
            cell.labelSources.text = source.name;
            [cell.buttonAdd setImage:[UIImage imageNamed:@"lockCanvas"] forState:UIControlStateNormal];
            [cell.buttonAdd setTintColor:[UIColor colorWithRed:(CGFloat) (25.0 / 255.0) green:(CGFloat) (151.0 / 255.0) blue:(CGFloat) (255.0 / 255.0) alpha:1.0]];
        }
        else
        {
            cell.labelSources.text = source.name;
            [cell.buttonAdd setImage:[UIImage imageNamed:@"add"] forState:UIControlStateNormal];
        }
        return cell;
    }
    else if ([object isKindOfClass:[Subscription class]])
    {
        Subscription *subscription = object;

        SubscribeViewCell *cell = (SubscribeViewCell *) [tableView dequeueReusableCellWithIdentifier:NSStringFromClass([SubscribeViewCell class])];

        cell.labelSubscription.text = subscription.value;
        cell.switchSubscription.tag = indexPath.row;
        [cell.switchSubscription setOn:subscription.hasSubscribed];

        return cell;
    }
    else
    {
        return [UITableViewCell new];
    }
}

- (void) clickedAddButton:(SourcesViewCell *)cell button:(UIButton *)addButton
{
    Source *sourceForRow;
    Service *serviceForRow = [subscriptionListData serviceAtIndex:addButton.tag];
    NSArray *array = dictServiceSubscriptionList[serviceForRow.serviceId];

    id object = array[(NSUInteger) cell.tag];

    if ([object isKindOfClass:[Source class]] && ![(Source *) object valueAllowed] && [[(Source *) object subscriptions] count] == 1)
    {
        currentSource = (Source *) object;
        currentSub = [currentSource subscriptions][0];
        doSubscribe = NO;
        doUnsubscribe = !doSubscribe;

        NSString *title = [NSString stringWithFormat:@"Unsubscribe from %@", currentSource.name];

        UIAlertView *alert = [[UIAlertView alloc] initWithTitle:nil message:title delegate:self cancelButtonTitle:@"Cancel" otherButtonTitles:@"OK", nil];
        alert.alertViewStyle = UIAlertViewStyleDefault;
        [alert show];
    } else if ([object isKindOfClass:[Source class]])
    {
        currentSource = (Source *) object;
        doSubscribe = YES;
        doUnsubscribe = !doSubscribe;

        NSString *title = [NSString stringWithFormat:@"Subscribe to %@", currentSource.name];

        UIAlertView *alert = [[UIAlertView alloc] initWithTitle:nil message:title delegate:self cancelButtonTitle:@"Cancel" otherButtonTitles:@"OK", nil];
        if (currentSource.valueAllowed)
        {
            alert.alertViewStyle = UIAlertViewStylePlainTextInput;
            [[alert textFieldAtIndex:0] setPlaceholder:sourceForRow.valueHint];
        } else
        {
            alert.alertViewStyle = UIAlertViewStyleDefault;
        }
        [alert show];
    } else if (serviceForRow.isLocked)
    {
//        [self performSelector: @selector(buttonServiceLockUnlock:) withObject:object afterDelay: 0.0];

        NSLog(@"clicked on locked service - %@", serviceForRow.name);
    } else
    {
        NSLog(@"else");
        NSLog(@"%@", object);
    }
}

- (void) alertView:(UIAlertView *)alertView clickedButtonAtIndex:(NSInteger)buttonIndex
{
    if (buttonIndex != [alertView cancelButtonIndex])
    {
        if (doSubscribe)
        {
            if (currentSource.valueAllowed && [[[alertView textFieldAtIndex:0] text] length] > 0)
            {
                [[NSNotificationCenter defaultCenter] postNotificationName:ENSubscribeRequest object:[SubscribeRequest fromJSON:@{@"source_id" : currentSource.sourceId, @"value" : [[alertView textFieldAtIndex:0] text]}]];
            } else if (!currentSource.valueAllowed)
            {
                [[NSNotificationCenter defaultCenter] postNotificationName:ENSubscribeRequest object:[SubscribeRequest fromJSON:@{@"source_id" : currentSource.sourceId}]];
            }
        }
        if (doUnsubscribe && currentSub != nil)
        {
            [[NSNotificationCenter defaultCenter] postNotificationName:ENUnsubscribeRequest object:[UnsubscribeRequest fromJSON:@{@"id" : currentSub.subscriptionId}]];
        }
    }
}

- (IBAction)buttonServiceLockUnlock:(UIButton *)sender
{
    Service *service = [subscriptionListData serviceAtIndex:sender.tag];

    if (service.isLocked)
    {
        [[UIApplication sharedApplication] openURL:[NSURL URLWithString:service.unlockURL]];
    }
    else
    {
        NSLog(@"service is not locked");
    }
}

@end
