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
#import "NSString+FontAwesome.h"
#import "SubscriptionManager.h"
#import "Service.h"
#import "Source.h"
#import "Subscription.h"
#import "DataSource.h"
#import "ItemListManager.h"
#import "HUDNotification.h"

@interface RightMenuViewController () <HeaderViewDelegate> {
    NSMutableDictionary *dictExpand;
}

@property(strong, nonatomic) IBOutlet UIImageView *imageAvatar;
@property(strong, nonatomic) IBOutlet UILabel *labelUsername;
@property(strong, nonatomic) IBOutlet UILabel *labelCurrentPlan;
@property(strong, nonatomic) IBOutlet UILabel *labelPlanDescription;

@property(strong, nonatomic) IBOutlet UIButton *buttonUpgrade;
@property(strong, nonatomic) IBOutlet UITableView *tableView;

@end

@implementation RightMenuViewController {
@private
    SubscriptionList *_subscriptions;
    NSIndexPath *_selected;
}

#pragma mark - ViewLifeCycle

@synthesize subscriptions = _subscriptions;

@synthesize selected = _selected;

- (void)viewDidLoad {
    [super viewDidLoad];

    [self.tableView registerNib:[UINib nibWithNibName:@"HeaderView" bundle:nil] forHeaderFooterViewReuseIdentifier:@"HeaderView"];
    self.tableView.rowHeight = UITableViewAutomaticDimension;

    // Do any additional setup after loading the view.
    [self setNotifications];

    [[SubscriptionManager instance] fetchUsers];
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
}

#pragma mark - Source

- (void)setNotifications {
    [[NSNotificationCenter defaultCenter] addObserverForName:SubscriptionsProcessedNotification
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification) {
                                                      DDLogInfo(@"SubscriptionsProcessedNotification");

                                                      SubscriptionList *list = notification.object;
                                                      self.subscriptions = list;

                                                      [self.tableView reloadData];
                                                  }];
}

#pragma mark - Section

- (NSInteger *)numberOfSectionsInTableView:(UITableView *)tableView {
    return (int)[self.subscriptions count] + 1;
}

// HeaderView
- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    if (section == 0) {
        HeaderView *headerView = [tableView dequeueReusableHeaderFooterViewWithIdentifier:@"HeaderView"];
        headerView.delegate = self;
        headerView.buttonExpand.tag = section;
        headerView.labelName.text = @"Everything";
        [headerView.ImageViewIcon setImageWithURL:[NSURL URLWithString:@"https://cdn3.iconfinder.com/data/icons/glypho-free/64/home-128.png"]];

        [headerView setTag:section];
        [headerView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(sectionSelected:)]];

        long total = 0;
        for (Service *service in self.subscriptions.list) {
            for (Source *src in service.sources) {
                for (Subscription *sub in src.subscriptions) {
                    total += [sub.count longValue];
                }
            }
        }
        DDLogInfo(@"Everything = %d", total);

        if (total > 1000) {
            headerView.labelCount.text = @"999+";
        } else {
            headerView.labelCount.text = [NSString stringWithFormat:@"%ld", total];
        }

        return headerView;
    }

    Service *service = [self.subscriptions serviceAtIndex:section];

    HeaderView *headerView = [tableView dequeueReusableHeaderFooterViewWithIdentifier:@"HeaderView"];
    headerView.delegate = self;
    headerView.buttonExpand.tag = section;
    headerView.labelName.text = service.name;
    [headerView.ImageViewIcon setImageWithURL:[NSURL URLWithString:service.icon]];

    [headerView setTag:section];
    [headerView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(sectionSelected:)]];

    long total = 0;
    for (Source *src in service.sources) {
        for (Subscription *sub in src.subscriptions) {
            total += [sub.count longValue];
        }
    }
    DDLogInfo(@"%@ = %d", service.name, total);
    
    if (total > 1000) {
        headerView.labelCount.text = @"999+";
    } else {
        headerView.labelCount.text = [NSString stringWithFormat:@"%ld", total];
    }

    NSString *strSectionTag = [NSString stringWithFormat:@"%ld", (long) section - (NSInteger) 1];
    NSNumber *dictNumber = [dictExpand objectForKey:strSectionTag];

    [headerView.buttonExpand.titleLabel setFont:[UIFont fontWithName:@"FontAwesome" size:20.0]];
    bool selected = [dictNumber boolValue];
    if (selected) {
        headerView.buttonExpand.titleLabel.text = [NSString fontAwesomeIconStringForEnum:FAChevronUp];
    }
    else {
        headerView.buttonExpand.titleLabel.text = [NSString fontAwesomeIconStringForEnum:FAChevronDown];
    }

    if (section == 0) {
        headerView.buttonExpand.enabled = NO;
        headerView.buttonExpand.titleLabel.text = [NSString fontAwesomeIconStringForEnum:FAChevronDown];
    }
    return headerView;
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    return 40;
}

#pragma mark - Cells

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger *)section {
    if (section == 0) {
        return (NSInteger) 0;
    }

    Service *service = [self.subscriptions serviceAtIndex:section];

    int total = 0;
    for (Source *source in service.sources) {
        for (Subscription *subscription in source.subscriptions) {
            total++;
        }
    }

    return (NSInteger)total;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    Service *service = [self.subscriptions serviceAtIndex:indexPath.section];

    Source *source = nil;
    Subscription *subscription = nil;
    int total = 0;
    for (Source *src in service.sources) {
        for (Subscription *sub in src.subscriptions) {
            if (total++ == indexPath.row) {
                source = src;
                subscription = sub;

                break;
            }
        }
    }

    RightMenuViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"RightMenuViewCell"];

    cell.labelName.text = source.name;
    if ([subscription.count intValue] > 1000) {
        cell.labelCount.text = @"999+";
    } else {
        cell.labelCount.text = [NSString stringWithFormat:@"%@", subscription.count];
    }

    if (subscription.filterAllowed && subscription.valueAllowed) {
        cell.labelDescription.text = [NSString stringWithFormat:@"%@ %@", subscription.filter, subscription.value];
    } else if (subscription.filterAllowed) {
        cell.labelDescription.text = subscription.filter;
    } else if (subscription.valueAllowed) {
        cell.labelDescription.text = subscription.value;
    }

    cell.selectionStyle = UITableViewCellSelectionStyleGray;
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    Service *service = [self.subscriptions serviceAtIndex:indexPath.section];

    Source *source = nil;
    Subscription *subscription = nil;
    int total = 0;
    for (Source *src in service.sources) {
        for (Subscription *sub in src.subscriptions) {
            if (total++ == indexPath.row) {
                source = src;
                subscription = sub;

                break;
            }
        }
    }

    DataSource *ds = [[DataSource alloc] init];
    [ds setOnlyNotRead:YES];
    [ds addSubscription:subscription];
    
    [[ItemListManager instance] setDataSource:ds];
    [[ItemListManager instance] loadWithNotification:[[HUDNotification alloc] initWithView:[[[[[UIApplication sharedApplication] delegate] window] rootViewController] view]]];

    self.selected = indexPath;

    [self.slidingViewController resetTopViewAnimated:YES];
}

#pragma mark - Actions

- (IBAction)buttonUpgrade:(UIButton *)sender {
    DDLogInfo(@"UPGRADE");

    [self.slidingViewController resetTopViewAnimated:YES];
}

- (IBAction)SubscribeButton:(UIButton *)sender {
    DDLogInfo(@"SUBSCRIBE");
}

-(void)sectionSelected:(UIGestureRecognizer *)sender {
    if (self.selected != nil) {
        [self.tableView deselectRowAtIndexPath:self.selected animated:YES];
    }

    if (sender.view.tag == 0) {
        DDLogInfo(@"SELECTED Everything");

        DataSource *ds = [[DataSource alloc] init];
        [ds setOnlyNotRead:YES];

        [[ItemListManager instance] setDataSource:ds];
        [[ItemListManager instance] loadWithNotification:[[HUDNotification alloc] initWithView:[[[[[UIApplication sharedApplication] delegate] window] rootViewController] view]]];

        [self.slidingViewController resetTopViewAnimated:YES];

        return;
    }

    Service *service = [self.subscriptions serviceAtIndex:sender.view.tag];

    DDLogInfo(@"SELECTED %@", service.name);

    DataSource *ds = [[DataSource alloc] init];
    [ds setOnlyNotRead:YES];
    [ds addService:service];

    [[ItemListManager instance] setDataSource:ds];
    [[ItemListManager instance] loadWithNotification:[[HUDNotification alloc] initWithView:[[[[[UIApplication sharedApplication] delegate] window] rootViewController] view]]];

    [self.slidingViewController resetTopViewAnimated:YES];
}

#pragma mark - HeaderView Delegate

- (void)clickedCollapsedButton:(UIButton *)abutton {
    DDLogInfo(@"Collapsed");

//    NSString *strsectionTag = [NSString stringWithFormat:@"%ld", (long) abutton.tag];
//    NSNumber *dictNumber = [dictExpand objectForKey:strsectionTag];
//    bool selected = [dictNumber boolValue];
//
//    if (selected) {
//        [dictExpand setObject:[NSNumber numberWithBool:NO] forKey:strsectionTag];
//    }
//    else {
//        [dictExpand setObject:[NSNumber numberWithBool:YES] forKey:strsectionTag];
//    }
//
//    [self.tableView reloadSections:[NSIndexSet indexSetWithIndex:abutton.tag] withRowAnimation:UITableViewRowAnimationAutomatic];
}
@end
