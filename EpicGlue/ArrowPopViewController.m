//
//  ArrowPopViewController.m
//  EpicGlue
//
//  Created by Infoenum02 on 03/08/15.
//  Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "ArrowPopViewController.h"
#import "RightMenuViewCell.h"
#import "Constants.h"
#import "ItemManager.h"

@interface ArrowPopViewController () {
    NSArray *arrayImage;
}
@end

@implementation ArrowPopViewController

- (void)viewDidLoad {
    [super viewDidLoad];

    if ([ItemManager instance].selectedTab == Glued) {
        self.arrayData = @[NSLocalizedString(@"Unglue", nil), NSLocalizedString(@"Open in Safari", nil), NSLocalizedString(@"Share", nil)];
    } else {
        self.arrayData = @[NSLocalizedString(@"Glue", nil), NSLocalizedString(@"Open in Safari", nil), NSLocalizedString(@"Share", nil)];
    }
    arrayImage = @[@"Glue", @"Safari", @"share"];
    self.tableView.tableFooterView = [[UIView alloc] initWithFrame:CGRectZero];
}


#pragma mark - Table view data source

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.arrayData.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    RightMenuViewCell *cell = (RightMenuViewCell *) [tableView dequeueReusableCellWithIdentifier:@"Cell" forIndexPath:indexPath];
    cell.labelArrowData.text = self.arrayData[(NSUInteger) indexPath.row];
    cell.imageview.image = [UIImage imageNamed:arrayImage[(NSUInteger) indexPath.row]];
    [cell setSelectionStyle:UITableViewCellSelectionStyleNone];

    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    if (self.delegate != nil && [self.delegate respondsToSelector:@selector(clickedSelectedIndex:)]) {
        [self.delegate clickedSelectedIndex:indexPath.row];
    }
}


@end
