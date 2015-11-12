//
//  SourcesViewCell.m
//  EpicGlue
//
//  Created by IEMacBook01 on 08/10/15.
//  Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "SourcesViewCell.h"

@implementation SourcesViewCell

- (void) awakeFromNib
{

    _labelSources.text = @"";
    [_buttonAdd setImage:[UIImage new] forState:UIControlStateNormal];
    // Initialization code
}

- (void) setSelected:(BOOL)selected animated:(BOOL)animated
{
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}

- (IBAction)buttonAddAction:(UIButton *)sender
{
    [self.delegate clickedAddButton:self button:sender];
}


@end
