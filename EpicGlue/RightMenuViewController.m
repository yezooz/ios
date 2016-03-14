//
//  RightMenuViewController.m
//  EpicGlue
//
//  Copyright (c) 2015-16 OnlyEpicApps. All rights reserved.
//

#import "RightMenuViewController.h"
#import "RightMenuViewCell.h"
#import "ECSlidingViewController.h"
#import "UIViewController+ECSlidingViewController.h"
#import "SubscriptionList.h"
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
#import "FeedbackViewController.h"
#import "CurrentSession.h"
#import "ItemColors.h"
#import "PlanListCollectionViewController.h"
#import "SelectedService.h"
#import "ServiceHeader.h"
#import "CommonHeader.h"
#import "UIColor+RGB.h"

@interface RightMenuViewController () <HeaderServiceTableViewDelegate, HeaderCommonTableViewDelegate>
@property(strong, nonatomic) IBOutlet UILabel *labelUsername;
@property(strong, nonatomic) IBOutlet UILabel *labelCurrentPlan;
@property(strong, nonatomic) IBOutlet UIButton *buttonUpgrade;
@property(strong, nonatomic) IBOutlet UITableView *tableView;
@property(strong, nonatomic) IBOutlet UISegmentedControl *segmentAllAndUnread;
@property(strong, nonatomic) IBOutlet UIButton *buttonLogout;
@property(nonatomic) SubscriptionListMode listMode;
@property(assign) NSInteger numberOfSpecialHeaders;
@property(assign) NSInteger numberOfSpecialFooters;

- (void)updateMenu;

- (void)loadDefaultSettings;

- (UITableViewHeaderFooterView *)headerForShowEverything;

- (UITableViewHeaderFooterView *)headerForSubscribe;

- (UITableViewHeaderFooterView *)headerForManage;

- (UITableViewHeaderFooterView *)headerForFeedback;

- (void)setCounterByService:(Service *)service forHeaderView:(ServiceHeader *)headerView;

- (NSString *)cellIdentifier;
@end

@implementation RightMenuViewController

#pragma mark - View

- (void)viewDidLoad {
    [super viewDidLoad];

    [self loadDefaultSettings];

    // Hide logout Button
    self.buttonLogout.hidden = YES;

    // TableView
    [self registerClasses];
    self.tableView.rowHeight = UITableViewAutomaticDimension;

    self.numberOfSpecialHeaders = 2;
    self.numberOfSpecialFooters = 2;

    // Upgrade Button
    //    [self.buttonUpgrade.layer setShadowOffset:CGSizeMake(5, 5)];
    //    [self.buttonUpgrade.layer setShadowColor:[[UIColor colorWithWhite:0.330 alpha:1.000] CGColor]];
    //    [self.buttonUpgrade.layer setShadowOpacity:0.5];

    [[NSNotificationCenter defaultCenter] postNotificationName:ENReloadSubscriptionLists object:nil];

    [self setNotifications];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];

    [self updateMenu];
}

- (void)registerClasses {
    [self.tableView registerNib:[UINib nibWithNibName:@"CommonHeader" bundle:nil] forHeaderFooterViewReuseIdentifier:@"CommonHeader"];
    [self.tableView registerNib:[UINib nibWithNibName:@"ServiceHeader" bundle:nil] forHeaderFooterViewReuseIdentifier:@"ServiceHeader"];
}

- (void)loadDefaultSettings {
    // All/Unread
    self.segmentAllAndUnread.selectedSegmentIndex = [[CurrentSession instance] selectedSideBarOption];
    self.selectedShowAll = [[CurrentSession instance] selectedSideBarOption] == 0;

    // Username
    NSString *username = [[[UserManager instance] user] username];
    NSMutableAttributedString *userNameString = [[NSMutableAttributedString alloc] initWithString:[@"Hello," stringByAppendingString:username]];
    [userNameString addAttribute:NSFontAttributeName value:[UIFont fontWithName:@"AvenirNext-Medium" size:13.0] range:NSMakeRange(0, 6)];
    self.labelUsername.attributedText = userNameString;

    // Current Plan
    NSString *currentPlan = [[[[UserManager instance] user] plan] name];
    NSMutableAttributedString *currentPlanString = [[NSMutableAttributedString alloc] initWithString:[@"Your Plan is " stringByAppendingString:currentPlan]];
    [currentPlanString addAttribute:NSFontAttributeName value:[UIFont fontWithName:@"AvenirNext-Medium" size:13.0] range:NSMakeRange(0, 12)];
    self.labelCurrentPlan.attributedText = currentPlanString;

    // List display mode
    self.listMode = [[CurrentSession instance] subscriptionListMode];
}

#pragma mark - Notifications

- (void)setNotifications {
    [[NSNotificationCenter defaultCenter] addObserverForName:ENRefreshProfileSuccess
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification) {
                                                      self.labelUsername.text = [NSString stringWithFormat:@"%@ Plan", [[[[UserManager instance] user] plan] name]];
                                                      self.labelCurrentPlan.text = [[[[UserManager instance] user] plan] planDescription];
                                                  }];

    [[NSNotificationCenter defaultCenter] addObserverForName:SubscriptionsProcessedNotification
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification) {
                                                      DDLogInfo(@"%@", notification.name);

                                                      [self.tableView reloadData];
                                                  }];

    [[NSNotificationCenter defaultCenter] addObserverForName:CountersUpdatedNotification
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification) {
                                                      dispatch_async(dispatch_get_main_queue(), ^{
                                                          NSIndexPath *ipath = [self.tableView indexPathForSelectedRow];
                                                          [self.tableView reloadData];
                                                          [self.tableView selectRowAtIndexPath:ipath animated:NO scrollPosition:UITableViewScrollPositionNone];
                                                      });
                                                  }];
}

#pragma mark - Sections

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    NSMutableArray *arr = [NSMutableArray array];
    for (int i = 0; i < [SubscriptionManager instance].usersList.count; ++i) {
        Service *s = [[SubscriptionManager instance].usersList serviceAtIndex:i];
        if (self.selectedShowAll) {
            [arr addObject:s];
        } else {
            if ([s.counter.value intValue] > 0) {
                [arr addObject:s];
            }
        }
    }
    self.visibleServices = arr;

    return [arr count] + self.numberOfSpecialHeaders + self.numberOfSpecialFooters;
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    if (self.numberOfSpecialHeaders >= 1 && section == 0) {
        return [self headerForShowEverything];
    }
    if (self.numberOfSpecialHeaders >= 2 && section == 1) {
        return [self headerForSubscribe];
    }
    if (self.numberOfSpecialFooters >= 1 && self.numberOfSpecialHeaders + [self.visibleServices count] == section) {
        return [self headerForManage];
    }
    if (self.numberOfSpecialFooters >= 2 && self.numberOfSpecialHeaders + [self.visibleServices count] + 1 == section) {
        return [self headerForFeedback];
    }

    return [self headerForServiceAtSection:section - self.numberOfSpecialHeaders];
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    return 50;
}

#pragma mark - Sections Helpers

- (UITableViewHeaderFooterView *)headerForServiceAtSection:(NSInteger)section {
    Service *service = self.visibleServices[(NSUInteger) section];

    ServiceHeader *headerView = [self.tableView dequeueReusableHeaderFooterViewWithIdentifier:@"ServiceHeader"];
    headerView.delegate = self;
    headerView.buttonExpand.tag = section;
    headerView.labelName.text = service.name;

    ItemColors *color = [Settings colorForServiceName:service.shortName];
    headerView.colorView.backgroundColor = [color buttonActive];

    [headerView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(sectionSelected:)]];
    [headerView setTag:section];

    [self setCounterByService:service forHeaderView:headerView];

    return headerView;
}

- (UITableViewHeaderFooterView *)headerForShowEverything {
    CommonHeader *headerView = [self.tableView dequeueReusableHeaderFooterViewWithIdentifier:@"CommonHeader"];
    headerView.delegate = self;
    headerView.labelName.text = NSLocalizedString(@"Everything", nil);
    headerView.buttonExpand.hidden = YES;

    headerView.innerHeaderView.backgroundColor = [self colorForShowEverythingHeader];

    [headerView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(sectionSelected:)]];
    [headerView setTag:0];

    return headerView;
}

- (UITableViewHeaderFooterView *)headerForSubscribe {
    CommonHeader *headerView = [self.tableView dequeueReusableHeaderFooterViewWithIdentifier:@"CommonHeader"];
    headerView.delegate = self;
    headerView.labelName.text = NSLocalizedString(@"Subscribe", nil);
    headerView.buttonExpand.hidden = NO;

    headerView.innerHeaderView.backgroundColor = [self colorForSubscribeHeader];

    [headerView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(sectionSelected:)]];
    [headerView setTag:1];

    return headerView;
}

- (UITableViewHeaderFooterView *)headerForManage {
    CommonHeader *headerView = [self.tableView dequeueReusableHeaderFooterViewWithIdentifier:@"CommonHeader"];
    headerView.delegate = self;
    headerView.labelName.text = NSLocalizedString(@"Manage", nil);
    headerView.buttonExpand.hidden = NO;

    headerView.innerHeaderView.backgroundColor = [self colorForSubscribeHeader];

    [headerView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(sectionSelected:)]];
    [headerView setTag:1];

    return headerView;
}

- (UITableViewHeaderFooterView *)headerForFeedback {
    CommonHeader *headerView = [self.tableView dequeueReusableHeaderFooterViewWithIdentifier:@"CommonHeader"];
    headerView.delegate = self;
    headerView.labelName.text = NSLocalizedString(@"Feedback", nil);
    headerView.buttonExpand.hidden = NO;
//    headerView.buttonExpand.imageView = [UIImage imageNamed:@""];

    headerView.innerHeaderView.backgroundColor = [self colorForSubscribeHeader];

    [headerView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(sectionSelected:)]];
    [headerView setTag:1];

    return headerView;
}

- (UIColor *)colorForShowEverythingHeader {
    return [UIColor fromIntegerRed:2 Green:200 Blue:83];
}

- (UIColor *)colorForSubscribeHeader {
    return [UIColor fromIntegerRed:255 Green:229 Blue:127];
}

- (UIColor *)colorForOddCell {
    return [UIColor fromIntegerRed:255 Green:255 Blue:255];
}

- (UIColor *)colorForEvenCell {
    return [UIColor fromIntegerRed:230 Green:233 Blue:235];
}

#pragma mark - Rows

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    NSInteger row = section - self.numberOfSpecialHeaders;
    if (row < 0) {
        return 0;
    }

    // Time for footers
    if (row >= [self.visibleServices count]) {
        return 0;
    }

    int count = 0;
    Service *s = self.visibleServices[(NSUInteger) row];
    for (Source *source in s.sources) {
        for (Subscription *subscription in source.subscriptions) {
            if (self.selectedShowAll) {
                count++;
            } else {
                if ([subscription.counter.value intValue] > 0) {
                    count++;
                }
            }
        }
    }
    return count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    SelectedService *selectedService = [self selectedServiceByIndexPath:indexPath];

    RightMenuViewCell *cell = [tableView dequeueReusableCellWithIdentifier:[self cellIdentifier]];

    // Name
    cell.labelName.text = selectedService.source.name;

    // Description
    if ([selectedService.subscription.value length] > 0) {
//        cell.labelDescription.text = selectedService.subscription.value;
//        cell.labelName.text = [NSString stringWithFormat:@"%@ %@", cell.labelName.text, selectedService.subscription.value];
        cell.labelName.text = selectedService.subscription.value;
    } else {
        cell.labelDescription.text = @"";
    }

    // Counter
    if ([selectedService.subscription.counter.value longValue] > 1000) {
        cell.labelCount.text = @"(999+)";
    } else {
        cell.labelCount.text = [NSString stringWithFormat:@"(%ld)", [selectedService.subscription.counter.value longValue]];
    }

    // Select row
    if ([[CurrentSession instance] selectedSubscriptionId] == selectedService.subscription.subscriptionId) {
        self.selected = indexPath;
        [self.tableView selectRowAtIndexPath:indexPath animated:NO scrollPosition:UITableViewScrollPositionNone];
    }

    cell.colorView.backgroundColor = [Settings colorForServiceName:selectedService.service.shortName].buttonActive;
    cell.colorViewOnDescription.backgroundColor = [Settings colorForServiceName:selectedService.service.shortName].buttonActive;

    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    SelectedService *selectedService = [self selectedServiceByIndexPath:indexPath];

    [[ItemManager instance] setNewDataSourceWithSubscription:selectedService.subscription];
    [[ItemManager instance] loadWithNotification:[[HUDNotification alloc] initWithView:[[[[[UIApplication sharedApplication] delegate] window] rootViewController] view]]];

    self.selected = indexPath;

    [self.slidingViewController resetTopViewAnimated:YES];

    [[UserManager instance] setSelectedSourceId:selectedService.source.sourceId
                                        service:selectedService.service.shortName
                              andSubscriptionId:selectedService.subscription.subscriptionId];

    [Analytics event:EVSelectSubscription withProperties:@{
            @"service" : selectedService.service.name,
            @"source" : selectedService.source.name,
            @"subscription" : @(selectedService.subscription.subscriptionId)
    }];
}

#pragma mark - Row Helpers

- (void)setCounterByService:(Service *)service forHeaderView:(ServiceHeader *)headerView {
    if ([service.counter.value longValue] >= 1000) {
        headerView.labelCount.textAlignment = NSTextAlignmentLeft;
        headerView.labelCount.text = @"(999+)";
    } else {
        headerView.labelCount.text = [NSString stringWithFormat:@"(%ld)", [service.counter.value longValue]];
    }
}

- (NSArray *)currentListOfServicesToDisplay {
    return self.visibleServices;
}

- (SelectedService *)selectedServiceByIndexPath:(NSIndexPath *)indexPath {
    NSInteger row = indexPath.section - self.numberOfSpecialHeaders;

    Service *service = [self currentListOfServicesToDisplay][(NSUInteger) row];
    Source *source = nil;
    Subscription *subscription = nil;

    int currentRow = 0;
    for (Source *src in service.sources) {
        for (Subscription *sub in src.subscriptions) {
            if (!self.selectedShowAll && [sub.counter.value intValue] == 0) {
                continue;
            }

            if (currentRow++ == indexPath.row) {
                source = src;
                subscription = sub;

                break;
            }
        }
    }

    return [SelectedService selectedServiceWithService:service source:source subscription:subscription];
}

- (NSString *)cellIdentifier {
    SubscriptionListMode mode = SubscriptionListModeUnread;

    switch (mode) {
        case SubscriptionListModeUnread:
        case SubscriptionListModeGlued:
            return @"NameCell";
        case SubscriptionListModeManage:
        case SubscriptionListModeAdd:
            return @"NameWithIconCell";
        default:
            return @"NameCell";
    }
}

#pragma mark - Helpers

- (void)updateMenu {
    CGRect screenRect = [[UIScreen mainScreen] bounds];
    CGFloat screenWidth = screenRect.size.width;
    int widthValue = (int) screenWidth;

    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad) {
        UIInterfaceOrientation orientation = [[UIApplication sharedApplication] statusBarOrientation];
        if (orientation == UIInterfaceOrientationPortrait || orientation == UIDeviceOrientationPortraitUpsideDown) {
            self.view.frame = CGRectMake((CGFloat) (screenWidth * .65), 0, (CGFloat) (screenWidth * .35), self.view.frame.size.height);
        }
        else {
            self.view.frame = CGRectMake((CGFloat) (screenWidth * .74), 0, (CGFloat) (screenWidth * .26), self.view.frame.size.height);
        }
    }
    else {
        UIInterfaceOrientation orientation = [[UIApplication sharedApplication] statusBarOrientation];
        if (orientation == UIInterfaceOrientationPortrait || orientation == UIInterfaceOrientationPortraitUpsideDown) {
            self.view.frame = CGRectMake(widthValue / 4, 0, widthValue - (widthValue / 4), self.view.frame.size.height);
        }
        else {
            self.view.frame = CGRectMake(widthValue / 4, 0, widthValue - (widthValue / 4), self.view.frame.size.height);
        }

    }
    self.buttonUpgrade.layer.cornerRadius = self.buttonUpgrade.frame.size.height / 2;
}

#pragma mark - Actions

- (IBAction)buttonUpgrade:(UIButton *)sender {
    DDLogInfo(@"UPGRADE");

    PlanListCollectionViewController *planList = [[self storyboard] instantiateViewControllerWithIdentifier:@"PlanListCollectionViewController"];
    [self presentViewController:planList animated:YES completion:nil];

//    [[NSNotificationCenter defaultCenter] postNotificationName:@"UpgradeNotify" object:nil];
}

- (IBAction)SubscribeButton:(UIButton *)sender {
    DDLogInfo(@"SUBSCRIBE");

    UINavigationController *navController = [self.storyboard instantiateViewControllerWithIdentifier:@"SubscribeViewController"];
    [self presentViewController:navController animated:YES completion:nil];
}

- (IBAction)showEverything:(id)sender {
    if (self.selected != nil) {
        [self.tableView deselectRowAtIndexPath:self.selected animated:YES];
    }

    [[ItemManager instance] setNewDataSource];
    [[ItemManager instance] loadWithNotification:[[HUDNotification alloc] initWithView:[[[[[UIApplication sharedApplication] delegate] window] rootViewController] view]]];

    [self.slidingViewController resetTopViewAnimated:YES];

    [[UserManager instance] setSelectedSourceId:0
                                        service:nil
                              andSubscriptionId:0];

    [Analytics event:EVSelectAll];
}

- (void)sectionSelected:(UIGestureRecognizer *)sender {
    if (self.selected != nil) {
        [self.tableView deselectRowAtIndexPath:self.selected animated:YES];
    }

    Service *service = self.visibleServices[(NSUInteger) (sender.view.tag)];

    [[ItemManager instance] setNewDataSourceWithService:service];
    [[ItemManager instance] loadWithNotification:[[HUDNotification alloc] initWithView:[[[[[UIApplication sharedApplication] delegate] window] rootViewController] view]]];

    [self.slidingViewController resetTopViewAnimated:YES];

    [[UserManager instance] setSelectedSourceId:0
                                        service:service.shortName
                              andSubscriptionId:0];

    [Analytics event:EVSelectService withProperties:@{
            @"service" : service.name,
    }];
}

- (IBAction)buttonLogout:(UIButton *)sender {
    UIAlertController *alertController = [UIAlertController alertControllerWithTitle:NSLocalizedString(@"Confirmation", nil) message:NSLocalizedString(@"Are you Sure ?", nil) preferredStyle:UIAlertControllerStyleAlert];

    UIAlertAction *logoutAction = [UIAlertAction actionWithTitle:NSLocalizedString(@"Logout", nil) style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        [[UserManager instance] logout];
        [[NSNotificationCenter defaultCenter] postNotificationName:ENLogout object:nil];
    }];

    UIAlertAction *cancelAction = [UIAlertAction actionWithTitle:NSLocalizedString(@"Cancel", nil) style:UIAlertActionStyleCancel handler:^(UIAlertAction *action) {
        NSLog(@"Cancel");
    }];

    [alertController addAction:logoutAction];
    [alertController addAction:cancelAction];
    [self presentViewController:alertController animated:YES completion:nil];
}

- (IBAction)segmentAllAndUnread:(UISegmentedControl *)sender {
    [[CurrentSession instance] setSelectedSideBarOption:(NSUInteger) self.segmentAllAndUnread.selectedSegmentIndex];

    self.selectedShowAll = self.segmentAllAndUnread.selectedSegmentIndex == 0;
    [self.tableView reloadData];
}

- (IBAction)buttonFeedback:(UIButton *)sender {
    FeedbackViewController *feedController = [[self storyboard] instantiateViewControllerWithIdentifier:@"FeedbackViewController"];
    [self presentViewController:feedController animated:YES completion:nil];
}

- (IBAction)selectedCellItem:(UIButton *)sender {
    
}

@end
