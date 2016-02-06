//
//  RightMenuViewController.m
//  EpicGlue
//
//  Created by Infoenum02 on 16/07/15.
//  Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <CocoaLumberjack/DDLogMacros.h>
#import "RightMenuViewController.h"
#import "RightMenuViewCell.h"
#import "ECSlidingViewController.h"
#import "UIViewController+ECSlidingViewController.h"
#import "SubscriptionList.h"
#import "HeaderView.h"
#import "UIImageView+AFNetworking.h"
#import "Settings.h"
#import "SubscriptionManager.h"
#import "Service.h"
#import "Source.h"
#import "Subscription.h"
#import "ItemManager.h"
#import "HUDNotification.h"
#import "Counter.h"
#import "Analytics.h"
#import "UserManager.h"
#import "User.h"
#import "Plan.h"
#import "PayViewController.h"
#import "FeedbackViewController.h"
#import "CurrentSession.h"
#import "AppDelegate.h"

@interface RightMenuViewController () <HeaderViewDelegate>
{

}

@property(strong, nonatomic) IBOutlet UILabel *labelUsername;
@property(strong, nonatomic) IBOutlet UILabel *labelCurrentPlan;
@property(strong, nonatomic) IBOutlet UIButton *buttonUpgrade;
@property(strong, nonatomic) IBOutlet UITableView *tableView;
@property(strong, nonatomic) IBOutlet UISegmentedControl *segmentAllandUnread;
@property (strong, nonatomic) IBOutlet UIButton *buttonLogout;

@end

@implementation RightMenuViewController
{
    NSMutableArray *colorArray;
@private
    NSIndexPath *_selected;
    BOOL _selectedAll;
    NSArray *_visibleServices;
}

#pragma mark - ViewLifeCycle

@synthesize selected = _selected;

@synthesize selectedAll = _selectedAll;

@synthesize visibleServices = _visibleServices;

- (void) viewDidLoad
{
    [super viewDidLoad];
    
    colorArray =[NSMutableArray arrayWithObjects:[self colorWithHexString:@"#5B696F"],[self colorWithHexString:@"#4A565A"], nil];
    
    self.segmentAllandUnread.selectedSegmentIndex = [[CurrentSession instance] selectedSideBarOption];
    self.selectedAll = [[CurrentSession instance] selectedSideBarOption] == 0;
    
    NSString *usreName=@"Johnny!";
    NSMutableAttributedString *userNameString = [[NSMutableAttributedString alloc] initWithString:[@"Hello," stringByAppendingString:usreName]];
    [userNameString addAttribute:NSFontAttributeName value:[UIFont fontWithName:@"AvenirNext-Medium" size:13.0] range:NSMakeRange(0, 6)];
    
    NSString *currentPlan=@"Primium";
    NSMutableAttributedString *currentPlanString = [[NSMutableAttributedString alloc] initWithString:[@"Your Plan is " stringByAppendingString:currentPlan]];
    [currentPlanString addAttribute:NSFontAttributeName value:[UIFont fontWithName:@"AvenirNext-Medium" size:13.0] range:NSMakeRange(0, 12)];
    
    self.labelUsername.attributedText = userNameString;
    self.labelCurrentPlan.attributedText = currentPlanString;
    
    //Hide logout Button
    self.buttonLogout.hidden=YES;
    

    // TabelView
    [self.tableView registerNib:[UINib nibWithNibName:@"HeaderView" bundle:nil] forHeaderFooterViewReuseIdentifier:@"HeaderView"];
    self.tableView.rowHeight = UITableViewAutomaticDimension;

    // Upgrade Button
//    [self.buttonUpgrade.layer setShadowOffset:CGSizeMake(5, 5)];
//    [self.buttonUpgrade.layer setShadowColor:[[UIColor colorWithWhite:0.330 alpha:1.000] CGColor]];
//    [self.buttonUpgrade.layer setShadowOpacity:0.5];
    

    [[NSNotificationCenter defaultCenter] postNotificationName:ENReloadSubscriptionLists object:nil];

    [self setNotifications];
    
}
-(UIColor* )colorWithHexString:(NSString*)string
{
    NSString *stringColor = string;
    NSUInteger red, green, blue;
    sscanf([stringColor UTF8String], "#%2lX%2lX%2lX", &red, &green, &blue);
    
    return [UIColor colorWithRed:red/255.0 green:green/255.0 blue:blue/255.0 alpha:1];
}
-(void)viewDidLayoutSubviews
{
    [super viewDidLayoutSubviews];
//    self.view.frame=CGRectMake(80, 0, 240  ,self.view.frame.size.height);

    [self UpdateMenu];
}

- (void) UpdateMenu
{
//    AppDelegate *appdelegate = (AppDelegate*)[[UIApplication sharedApplication] delegate];
    
    CGRect screenRect = [[UIScreen mainScreen] bounds];
    CGFloat screenwidth = screenRect.size.width;
    int widthValue=screenwidth;
   
    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad)
    {
        UIInterfaceOrientation orientation = [[UIApplication sharedApplication] statusBarOrientation];
        if (orientation == UIInterfaceOrientationPortrait || orientation == UIDeviceOrientationPortraitUpsideDown)
        {
            // portrait

            self.view.frame=CGRectMake(screenwidth *.65, 0, screenwidth *.35  ,self.view.frame.size.height);
        }
        else
        {
            //             landscape
           self.view.frame=CGRectMake(screenwidth *.74, 0, screenwidth *.26  ,self.view.frame.size.height);
        }
    }
    else
    {
        UIInterfaceOrientation orientation = [[UIApplication sharedApplication] statusBarOrientation];
        if (orientation == UIInterfaceOrientationPortrait || orientation == UIInterfaceOrientationPortraitUpsideDown)
        {
            self.view.frame=CGRectMake(widthValue/4, 0, widthValue-(widthValue/4)  ,self.view.frame.size.height);
//            appdelegate.slidingController.anchorLeftRevealAmount =screenwidth *.75;
            
        }
        else
        {
            self.view.frame=CGRectMake(widthValue/4, 0, widthValue-(widthValue/4) ,self.view.frame.size.height);
//            appdelegate.slidingController.anchorLeftRevealAmount =widthValue -(widthValue/4);
        }

    }
    
    
    
    self.buttonUpgrade.layer.cornerRadius=self.buttonUpgrade.frame.size.height/2;

}
#pragma mark - Source

- (void) setNotifications
{
    [[NSNotificationCenter defaultCenter] addObserverForName:ENRefreshProfileSuccess
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification)
                                                  {
                                                      self.labelUsername.text = [NSString stringWithFormat:@"%@ Plan", [[[[UserManager instance] user] plan] name]];
                                                      self.labelCurrentPlan.text = [[[[UserManager instance] user] plan] description];
                                                  }];

    [[NSNotificationCenter defaultCenter] addObserverForName:SubscriptionsProcessedNotification
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification)
                                                  {
                                                      DDLogInfo(@"%@", notification.name);

                                                      [self.tableView reloadData];
                                                  }];

    [[NSNotificationCenter defaultCenter] addObserverForName:CountersUpdatedNotification
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification)
                                                  {
//                                                      DDLogInfo(@"%@", CountersUpdatedNotification);

                                                      dispatch_async(dispatch_get_main_queue(), ^
                                                      {
                                                          // TODO: Fix "Unable to simultaneously satisfy constraints" first
//                                                          NSArray<NSIndexPath *> *visibleRows = [self.tableView indexPathsForVisibleRows];
//                                                          NSMutableIndexSet *visibleSections = [NSMutableIndexSet indexSet];
//                                                          for (NSNumber *row in [NSSet setWithArray:[visibleRows valueForKey:@"section"]]) {
//                                                              DDLogInfo(@"%ld", [row longValue]);
//                                                              [visibleSections addIndex:(NSUInteger) [row integerValue]];
//                                                          }

//                                                          [self.tableView reloadRowsAtIndexPaths:visibleRows withRowAnimation:UITableViewRowAnimationNone];
//                                                          [self.tableView reloadSections:visibleSections withRowAnimation:UITableViewRowAnimationNone];

                                                          NSIndexPath *ipath = [self.tableView indexPathForSelectedRow];
                                                          [self.tableView reloadData];
                                                          [self.tableView selectRowAtIndexPath:ipath animated:NO scrollPosition:UITableViewScrollPositionNone];
                                                      });
                                                  }];
}

#pragma mark - Section

- (NSInteger) numberOfSectionsInTableView:(UITableView *)tableView
{
//    NSMutableArray *arr = [NSMutableArray array];
//    for (int i = 0; i < [[[SubscriptionManager instance] usersList] count]; ++i)
//    {
//        Service *s = [[[SubscriptionManager instance] usersList] serviceAtIndex:i];
//        if (self.selectedAll)
//        {
//            [arr addObject:s];
//        } else
//        {
//            if ([s.counter.value intValue] > 0)
//            {
//                [arr addObject:s];
//            }
//        }
//    }
//    self.visibleServices = arr;
//
//    return [arr count] + 1;
    return 2;
}

// HeaderView
- (UIView *) tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section
{
    if (section == 0)
    {
        HeaderView *headerView = (HeaderView *) [tableView dequeueReusableHeaderFooterViewWithIdentifier:@"HeaderView"];
        headerView.delegate = self;
        headerView.buttonExpand.tag = section;
        headerView.labelName.textAlignment = NSTextAlignmentLeft;
        headerView.colorView.layer.cornerRadius=8;
        headerView.colorView.backgroundColor=[UIColor colorWithRed:247/255.0 green:172/255.0 blue:17/255.0 alpha:1.0];
//        headerView.labelName.text = @"Everything";
//        [headerView.ImageViewIcon setImageWithURL:[NSURL URLWithString:@"https://cdn3.iconfinder.com/data/icons/glypho-free/64/home-128.png"]];
        headerView.labelName.text=@"INSTAGRAM";
        [headerView setTag:section];
        [headerView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(sectionSelected:)]];

        if ([[SubscriptionManager instance].counter.value longValue] >= 1000)
        {
            headerView.labelCount.textAlignment = NSTextAlignmentLeft;
            headerView.labelCount.text = @"999+";
        } else
        {
            headerView.labelCount.text = [NSString stringWithFormat:@"( %ld )", [[SubscriptionManager instance].counter.value longValue]];
        }

        return headerView;
    }
    //new code
    if (section == 1)
    {
       
        HeaderView *headerView = (HeaderView *) [tableView dequeueReusableHeaderFooterViewWithIdentifier:@"HeaderView"];
        headerView.delegate = self;
        headerView.buttonExpand.tag = section;
        headerView.labelName.textAlignment = NSTextAlignmentLeft;
        headerView.colorView.layer.cornerRadius=8;
        headerView.colorView.backgroundColor=[UIColor blueColor];
        //        headerView.labelName.text = @"Everything";
        //        [headerView.ImageViewIcon setImageWithURL:[NSURL URLWithString:@"https://cdn3.iconfinder.com/data/icons/glypho-free/64/home-128.png"]];
        headerView.labelName.text=@"LOREN";
        [headerView setTag:section];
        [headerView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(sectionSelected:)]];
        
        if ([[SubscriptionManager instance].counter.value longValue] >= 1000)
        {
            headerView.labelCount.textAlignment = NSTextAlignmentLeft;
            headerView.labelCount.text = @"999+";
        } else
        {
            headerView.labelCount.text = [NSString stringWithFormat:@"( %ld )", [[SubscriptionManager instance].counter.value longValue]];
        }
        
        return headerView;
    }

//end
    
    Service *service = self.visibleServices[(NSUInteger) (section - 1)];

    HeaderView *headerView = (HeaderView *) [tableView dequeueReusableHeaderFooterViewWithIdentifier:@"HeaderView"];
    headerView.delegate = self;
    headerView.buttonExpand.tag = section;
    headerView.labelName.text = service.name;
    [headerView.ImageViewIcon setImageWithURL:[NSURL URLWithString:service.icon]];

    [headerView setTag:section];
    [headerView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(sectionSelected:)]];

    if ([service.counter.value longValue] >= 1000)
    {
        headerView.labelCount.textAlignment = NSTextAlignmentLeft;
        headerView.labelCount.text = @"999+";
    } else
    {
        headerView.labelCount.text = [NSString stringWithFormat:@"( %ld )", [service.counter.value longValue]];
    }

    return headerView;
}

- (CGFloat) tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section
{
    return 40;
}

#pragma mark - Cells

- (NSInteger) tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    if (section == 0)
    {
        return (NSInteger) 2;
    }
    if (section == 1)
    {
        return (NSInteger) 2;
    }
    Service *s = self.visibleServices[(NSUInteger) (section - 1)];
    int count = 0;
    for (Source *source in s.sources)
    {
        for (Subscription *subscription in source.subscriptions)
        {
            if (self.selectedAll)
            {
                count++;
            } else
            {
                if ([subscription.counter.value intValue] > 0)
                {
                    count++;
                }
            }
        }
    }
    return count;
    

}

- (UITableViewCell *) tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    Service *service = self.visibleServices[(NSUInteger) (indexPath.section - 1)];
    Source *source = nil;
    Subscription *subscription = nil;

    int total = 0;
    for (Source *src in service.sources)
    {
        for (Subscription *sub in src.subscriptions)
        {
            if (!self.selectedAll && [sub.counter.value intValue] == 0)
            {
                continue;
            }

            if (total++ == indexPath.row)
            {
                source = src;
                subscription = sub;

                break;
            }
        }
    }

    NSString *cellId = @"RightMenuViewCell";
    if ([subscription.value length] > 0)
    {
        cellId = @"RightMenuWithDescriptionViewCell";
    }

    RightMenuViewCell *cell = (RightMenuViewCell *) [tableView dequeueReusableCellWithIdentifier:cellId];

    //new code for cell place holder
            cell.cellBackgroundView.backgroundColor = [colorArray objectAtIndex:indexPath.row];
    cell.labelName.text=@"LIMARK MERIN";
  

    if (indexPath.section ==0)
    {
         cell.colorView.backgroundColor=[UIColor colorWithRed:247/255.0 green:172/255.0 blue:17/255.0 alpha:1.0];
    }
    else
    {
        cell.colorView.backgroundColor=[UIColor blueColor];
    }
   
    
//end
//    cell.labelName.text = source.name;
    if ([subscription.counter.value longValue] > 1000)
    {
        cell.labelCount.text = @"( 999+ )";
    } else
    {
        cell.labelCount.text = [NSString stringWithFormat:@"( %ld )", [subscription.counter.value longValue]];
    }

    if ([subscription.value length] > 0)
    {
        cell.labelDescription.text = subscription.value;
    } else
    {
        cell.labelDescription.text = @"";
    }

    if ([[CurrentSession instance] selectedSubscriptionId] == [subscription.subscriptionId unsignedIntegerValue])
    {
        self.selected = indexPath;
        [self.tableView selectRowAtIndexPath:indexPath animated:NO scrollPosition:UITableViewScrollPositionNone];
    }

//    cell.selectionStyle = UITableViewCellSelectionStyleGray;
    return cell;
}

- (void) tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
//    Service *service = self.visibleServices[(NSUInteger) (indexPath.section - 1)];
//    Source *source = nil;
//    Subscription *subscription = nil;
//
//    int total = 0;
//    for (Source *src in service.sources)
//    {
//        for (Subscription *sub in src.subscriptions)
//        {
//            if (!self.selectedAll && [sub.counter.value intValue] == 0)
//            {
//                continue;
//            }
//
//            if (total++ == indexPath.row)
//            {
//                source = src;
//                subscription = sub;
//
//                break;
//            }
//        }
//    }
//
//    [[ItemManager instance] setNewDataSourceWithSubscription:subscription];
//    [[ItemManager instance] loadWithNotification:[[HUDNotification alloc] initWithView:[[[[[UIApplication sharedApplication] delegate] window] rootViewController] view]]];
//
//    self.selected = indexPath;
//
//    [self.slidingViewController resetTopViewAnimated:YES];
//
//    [[UserManager instance] setSelectedSourceId:(NSUInteger) [source.sourceId integerValue]
//                                        service:service.shortName
//                              andSubscriptionId:(NSUInteger) [subscription.subscriptionId integerValue]];
//
//    [Analytics event:EVSelectSubscription withProperties:@{
//            @"service" : service.name,
//            @"source" : source.name,
//            @"subscription" : subscription.subscriptionId
//    }];
}

#pragma mark - Actions

- (IBAction)buttonUpgrade:(UIButton *)sender
{
    DDLogInfo(@"UPGRADE");

    PayViewController *payController = (PayViewController *) [[self storyboard] instantiateViewControllerWithIdentifier:@"PayViewController"];
    payController.modalPresentationStyle = UIModalPresentationOverFullScreen;
    payController.modalTransitionStyle = UIModalTransitionStyleCrossDissolve;
    [self presentViewController:payController animated:YES completion:nil];

//    [self.slidingViewController resetTopViewAnimated:YES];
}

- (IBAction)SubscribeButton:(UIButton *)sender
{
    DDLogInfo(@"SUBSCRIBE");

    UINavigationController *navController = (UINavigationController *) [self.storyboard instantiateViewControllerWithIdentifier:@"SubscribeViewController"];
    navController.modalTransitionStyle = UIModalTransitionStyleCrossDissolve;
    [self presentViewController:navController animated:YES completion:nil];
}

- (void) sectionSelected:(UIGestureRecognizer *)sender
{
    if (self.selected != nil)
    {
        [self.tableView deselectRowAtIndexPath:self.selected animated:YES];
    }

    if (sender.view.tag == 0)
    {
        [[ItemManager instance] setNewDataSource];
        [[ItemManager instance] loadWithNotification:[[HUDNotification alloc] initWithView:[[[[[UIApplication sharedApplication] delegate] window] rootViewController] view]]];

        [self.slidingViewController resetTopViewAnimated:YES];

        [[UserManager instance] setSelectedSourceId:0
                                            service:nil
                                  andSubscriptionId:0];

        [Analytics event:EVSelectAll];

        return;
    }
    //New Code
    else if (sender.view.tag == 1)
    {
        [[ItemManager instance] setNewDataSource];
        [[ItemManager instance] loadWithNotification:[[HUDNotification alloc] initWithView:[[[[[UIApplication sharedApplication] delegate] window] rootViewController] view]]];
        
        [self.slidingViewController resetTopViewAnimated:YES];
        
        [[UserManager instance] setSelectedSourceId:0
                                            service:nil
                                  andSubscriptionId:0];
        
        [Analytics event:EVSelectAll];
        
        return;
    }
    //end

    Service *service = self.visibleServices[(NSUInteger) (sender.view.tag - 1)];

    [[ItemManager instance] setNewDataSourceWithService:service];
    [[ItemManager instance] loadWithNotification:[[HUDNotification alloc] initWithView:[[[[[UIApplication sharedApplication] delegate] window] rootViewController] view]]];

//    [self.slidingViewController resetTopViewAnimated:YES];

    [[UserManager instance] setSelectedSourceId:0
                                        service:service.shortName
                              andSubscriptionId:0];

    [Analytics event:EVSelectService withProperties:@{
            @"service" : service.name,
    }];
}

- (IBAction)buttonLogout:(UIButton *)sender
{
    UIAlertController *alertController = [UIAlertController alertControllerWithTitle:@"Confirmation" message:@"Are you Sure ?" preferredStyle:UIAlertControllerStyleAlert];

    UIAlertAction *logoutAction = [UIAlertAction actionWithTitle:@"Logout" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action)
    {
        [[UserManager instance] logout];
        [[NSNotificationCenter defaultCenter] postNotificationName:ENLogout object:nil];
    }];

    UIAlertAction *cancelAction = [UIAlertAction actionWithTitle:@"Cancel" style:UIAlertActionStyleCancel handler:^(UIAlertAction *action)
    {
        NSLog(@"Cancel");
    }];

    [alertController addAction:logoutAction];
    [alertController addAction:cancelAction];
    [self presentViewController:alertController animated:YES completion:nil];
}

- (IBAction)segmentAllandUnread:(UISegmentedControl *)sender
{
    [[CurrentSession instance] setSelectedSideBarOption:(NSUInteger) self.segmentAllandUnread.selectedSegmentIndex];

    self.selectedAll = self.segmentAllandUnread.selectedSegmentIndex == 0;
    [self.tableView reloadData];
}

- (IBAction)buttonFeedback:(UIButton *)sender
{
    FeedbackViewController *feedController = (FeedbackViewController *) [[self storyboard] instantiateViewControllerWithIdentifier:@"FeedbackViewController"];
    [self presentViewController:feedController animated:YES completion:nil];

}
@end
