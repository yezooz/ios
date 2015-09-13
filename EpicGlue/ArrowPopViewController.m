//
//  ArrowPopViewController.m
//  EpicGlue
//
//  Created by Infoenum02 on 03/08/15.
//  Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "ArrowPopViewController.h"
#import "RightMenuViewCell.h"

@interface ArrowPopViewController () {
    NSArray *arrayImage;
}
@end

@implementation ArrowPopViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.arrayData = @[@"Pin", @"Open", @"Open in Safari", @"Share"];
    arrayImage = @[@"Pin", @"earthmap", @"Safari", @"share1"];
    self.tableView.tableFooterView = [[UIView alloc] initWithFrame:CGRectZero];
}


#pragma mark - Table view data source

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    // Return the number of rows in the section.
    return self.arrayData.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    RightMenuViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"Cell" forIndexPath:indexPath];
    cell.labelArrowData.text = self.arrayData[indexPath.row];
    cell.imageview.image = [UIImage imageNamed:[arrayImage objectAtIndex:indexPath.row]];
    [cell setSelectionStyle:UITableViewCellSelectionStyleNone];

    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {

    if (self.delegate != nil && [self.delegate respondsToSelector:@selector(clickedSelectedIndex:)]) {
        [self.delegate clickedSelectedIndex:indexPath.row];
    }
}


@end
