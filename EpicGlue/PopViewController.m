//
//  PopViewController.m
//  EpicGlue
//
//  Created by Infoenum02 on 31/07/15.
//  Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "PopViewController.h"
//#import "CopyableCell.h"
#import "MBProgressHUD.h"

@interface PopViewController ()

@end

@implementation PopViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.labelUrl.text = self.popOverUrl;
}
- (NSInteger) numberOfSectionsInTableView:(UITableView *)tableView
{
    return 1;
}

- (NSInteger) tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    return self.tableData.count;
}

- (UITableViewCell *) tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    static NSString *cellId = @"CopyableCell";
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:cellId];
//    [cell setIndexPath:indexPath];
//    [cell setDelegate:self];
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    cell.accessoryType = UITableViewCellAccessoryNone;
    cell.textLabel.text = [self.tableData objectAtIndex:indexPath.row];
    
    return cell;
}
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
[self.tablePop selectRowAtIndexPath:indexPath animated:NO scrollPosition:UITableViewScrollPositionNone];

    [UIPasteboard generalPasteboard].string = [self.tableData objectAtIndex:indexPath.row];
        if (self.delegate != Nil && [self.delegate respondsToSelector:@selector(popviewController)])
        {
            [self.delegate popviewController];
    
        }
}

@end
