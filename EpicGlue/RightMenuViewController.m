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
#import "HeaderView.h"
#import "UIImageView+AFNetworking.h"
#import "Settings.h"

@interface RightMenuViewController ()<HeaderViewDelegate>
{
    NSArray *arrayData;
    NSMutableDictionary *dictExpand;
}

@property(strong, nonatomic) IBOutlet UIImageView *imageAvatar;
@property(strong, nonatomic) IBOutlet UILabel *labelUsername;
@property(strong, nonatomic) IBOutlet UILabel *labelCurrentPlan;
@property(strong, nonatomic) IBOutlet UILabel *labelPlanDescription;

@property(strong, nonatomic) IBOutlet UIButton *buutonUpgrade;
@property(strong, nonatomic) IBOutlet UITableView *tableView;

@end

@implementation RightMenuViewController {
@private
    NSArray *_subscriptions;
}

#pragma mark - ViewLifeCycle

@synthesize subscriptions = _subscriptions;

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self.tableView registerNib:[UINib nibWithNibName:@"HeaderView" bundle:nil] forHeaderFooterViewReuseIdentifier:@"HeaderView"];
    self.tableView.rowHeight = UITableViewAutomaticDimension;
    // Request
    {
        NSMutableURLRequest *request = [[NSMutableURLRequest alloc] initWithURL:[NSURL URLWithString:@"https://trello-attachments.s3.amazonaws.com/55b777905607ef0dbe26649f/55c056e52f22eb801730a3ba/18b7622d03d0f3b7867928425b50a5dc/data.json"]];
        request.HTTPMethod = @"GET";
        
        [NSURLConnection sendAsynchronousRequest:request queue:[NSOperationQueue mainQueue] completionHandler:^(NSURLResponse *response, NSData *data, NSError *connectionError)
         {
             
             //             NSString* responseString = [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding];
             //             NSLog(@"dic- %@",responseString);
             
             arrayData = [NSJSONSerialization JSONObjectWithData:data options:0 error:&connectionError];
             dictExpand = [[NSMutableDictionary alloc] init];
             int i;
             
             for (i=0; i<[arrayData count]; i++)
             {
                 NSString *strName = [NSString stringWithFormat:@"%d",i];
                 [dictExpand setObject:[NSNumber numberWithBool:NO]  forKey:strName];
                 
             }
             
             [self loadData];
         }];
    }
    
    // Do any additional setup after loading the view.
    [self setNotifications];
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
}

- (void)viewDidAppear:(BOOL)animated
{
    [super viewDidAppear:animated];
}

#pragma mark - Source

- (void)setNotifications {
    [[NSNotificationCenter defaultCenter] addObserverForName:SubscriptionsProcessedNotification
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification) {
                                                      self.subscriptions = notification.object;

                                                      [self.tableView reloadData];
                                                      NSLog(@"data reloaded");
                                                  }];
}

#pragma mark - UITableView Data Source

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{
    return arrayData.count;
}

//// HeaderViw
- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section
{
    HeaderView *headerView = [tableView dequeueReusableHeaderFooterViewWithIdentifier:@"HeaderView"];
    headerView.delegate =self;
    headerView.buttonExpand.tag = section;
    headerView.labelName.text = [[arrayData objectAtIndex:section] valueForKey:@"name"];
    [headerView.ImageViewIcon setImageWithURL:[NSURL URLWithString:[[arrayData objectAtIndex:section]valueForKey:@"icon"]]];
    headerView.labelCount.text = [[arrayData objectAtIndex:section] valueForKey:@"count"];
    NSString *strsectionTag = [NSString stringWithFormat:@"%ld",(long)section];
    NSNumber *dictNumber  =  [dictExpand objectForKey:strsectionTag];
    bool selected = [dictNumber boolValue];
        if(selected)
        {
            [headerView.buttonExpand setImage:[UIImage imageNamed:@"ArrowUp"] forState:UIControlStateNormal ];
        }
        else
        {
            [headerView.buttonExpand setImage:[UIImage imageNamed:@"arrow_down"] forState:UIControlStateNormal ];
        }
    
    if (section == 0)
    {
        headerView.buttonExpand.enabled = NO;
        [headerView.buttonExpand setImage:[UIImage imageNamed:@"arrow_down"] forState:UIControlStateNormal ];
    }
    return headerView;
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section{
    return 40;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    NSString *strSection = [NSString stringWithFormat:@"%ld",(long)section];
    NSNumber *dictNumber  =  [dictExpand objectForKey:strSection];
    bool selected = [dictNumber boolValue];
    
    if (selected == NO)
    {
        return 0;
    }
    else
    {
        NSDictionary *dictSection = [arrayData objectAtIndex:section];
        NSArray *arraySources = [dictSection valueForKey:@"sources"];
        return arraySources.count;
    }
    
    return 0;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    RightMenuViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"RightMenuViewCell"];

    NSDictionary *dictSection = [arrayData objectAtIndex:indexPath.section];
    
    NSArray *arraySources = [dictSection valueForKey:@"sources"];
    NSDictionary *dictSources = [arraySources objectAtIndex:indexPath.row];
    
    cell.labelName.text = [dictSources valueForKey:@"name"];
    cell.labelCount.text = [dictSources valueForKey:@"count"];
    cell.labelDescription.text = [dictSources valueForKey:@"description"];
    
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    return cell;
}

-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
    [self.slidingViewController resetTopViewAnimated:YES];
}


#pragma mark - Actions

- (IBAction)buttonUpgrade:(UIButton *)sender
{
    [self.slidingViewController resetTopViewAnimated:YES];
    
}

- (IBAction)SubscribeButton:(UIButton *)sender
{
    
}

- (void)loadData
{
    //    NSArray *twitterArray = [arrayData objectAtIndex:1];
    //    arrayTwitter = [twitterArray valueForKey:@"sources"];
    //
    //    NSArray *instagramArray = [arrayData lastObject];
    //    arrayInstagram = [instagramArray valueForKey:@"sources"];
}

#pragma mark - HeaderView Delegate

- (void)clickedCollapsedButton:(UIButton *)abutton
{
    NSString *strsectionTag = [NSString stringWithFormat:@"%ld",(long)abutton.tag];
    NSNumber *dictNumber  =  [dictExpand objectForKey:strsectionTag];
    bool selected = [dictNumber boolValue];
    
    if (selected)
    {
        [dictExpand setObject:[NSNumber numberWithBool:NO] forKey:strsectionTag];
    }
    else
    {
        [dictExpand setObject:[NSNumber numberWithBool:YES] forKey:strsectionTag];
    }
    
    [self.tableView reloadSections:[NSIndexSet indexSetWithIndex:abutton.tag] withRowAnimation:UITableViewRowAnimationAutomatic];
}
@end
