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
}

#pragma mark - ViewLifeCycle

@synthesize subscriptions = _subscriptions;

- (void)viewDidLoad {
    [super viewDidLoad];

    [self.tableView registerNib:[UINib nibWithNibName:@"HeaderView" bundle:nil] forHeaderFooterViewReuseIdentifier:@"HeaderView"];
    self.tableView.rowHeight = UITableViewAutomaticDimension;

    [[SubscriptionManager instance] fetchUsers];

    // Request
//    {
//        NSMutableURLRequest *request = [[NSMutableURLRequest alloc] initWithURL:[NSURL URLWithString:@"http://epic1:7000/subscriptions"]];
//        request.HTTPMethod = @"GET";
//
//        [NSURLConnection sendAsynchronousRequest:request queue:[NSOperationQueue mainQueue] completionHandler:^(NSURLResponse *response, NSData *data, NSError *connectionError) {
//
//            NSString* responseString = [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding];
//            DDLogInfo(@"dic- %@",responseString);
//
//            arrayData = [NSJSONSerialization JSONObjectWithData:data options:0 error:&connectionError];
//            dictExpand = [[NSMutableDictionary alloc] init];
//            int i;
//
//            for (i = 0; i < [arrayData count]; i++) {
//                NSString *strName = [NSString stringWithFormat:@"%d", i];
//                [dictExpand setObject:[NSNumber numberWithBool:NO] forKey:strName];
//
//            }
//
//            [self loadData];
//        }];
//    }

    // Do any additional setup after loading the view.
    [self setNotifications];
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
                                                      SubscriptionList *list = notification.object;
                                                      self.subscriptions = list;

                                                      [self.tableView reloadData];
                                                      DDLogInfo(@"data reloaded");
                                                  }];
}

#pragma mark - Section

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return [self.subscriptions count];
}

// HeaderView
- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    Service *service = [self.subscriptions serviceAtIndex:section];

    HeaderView *headerView = [tableView dequeueReusableHeaderFooterViewWithIdentifier:@"HeaderView"];
    headerView.delegate = self;
    headerView.buttonExpand.tag = section;
    headerView.labelName.text = service.name;
//    [headerView.ImageViewIcon setImageWithURL:[NSURL URLWithString:[[arrayData objectAtIndex:section] valueForKey:@"icon"]]];

    headerView.labelCount.text = @"100";
    NSString *strSectionTag = [NSString stringWithFormat:@"%ld", (long) section];
    NSNumber *dictNumber = [dictExpand objectForKey:strSectionTag];

//    [headerView.buttonExpand.titleLabel setFont:[UIFont fontWithName:@"FontAwesome" size:20.0]];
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
    Service *service = [self.subscriptions serviceAtIndex:section];

    int total = 0;
    for (Source *source in service.sources) {
        for (Subscription *subscription in source.subscriptions) {
            total++;
        }
    }

    return (NSInteger *)total;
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
    cell.labelCount.text = [NSString stringWithFormat:@"%d", subscription.count];
    cell.labelDescription.text = source.description;

    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [self.slidingViewController resetTopViewAnimated:YES];
}


#pragma mark - Actions

- (IBAction)buttonUpgrade:(UIButton *)sender {
    [self.slidingViewController resetTopViewAnimated:YES];
}

- (IBAction)SubscribeButton:(UIButton *)sender {

}

#pragma mark - HeaderView Delegate

- (void)clickedCollapsedButton:(UIButton *)abutton {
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
