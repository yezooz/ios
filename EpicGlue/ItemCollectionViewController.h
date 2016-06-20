//
//  ItemCollectionViewController.h
//  EpicGlue
//
//  Created by Marek on 14/03/2015.
//  Copyright (c) 2015-16 OnlyEpicApps. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "EpicGlue-Swift.h"

@class ItemManager;

@interface ItemCollectionViewController : UICollectionViewController <UICollectionViewDataSource, UICollectionViewDelegateFlowLayout, UISearchBarDelegate>

- (BOOL)isViewInTransition;

- (void)viewIsInTransition;

- (void)viewIsNotInTransition;
@end
