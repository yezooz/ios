//
//  ItemCollectionViewController.h
//  EpicGlue
//
//  Created by Marek on 14/03/2015.
//  Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <UIKit/UIKit.h>

@class ItemListManager;

@interface ItemCollectionViewController : UICollectionViewController <UICollectionViewDataSource, UICollectionViewDelegateFlowLayout,UISearchBarDelegate>

@property (strong, nonatomic) IBOutlet UICollectionView *collectionView;
@property (nonatomic) ItemListManager *itemListManager;
@property (nonatomic) NSTimer *timer;
@property (atomic) BOOL viewInTransition;
@property (nonatomic) CGFloat lastContentOffset;

- (void)scrollToTop;
- (void)onTimer;
- (void)syncReadItems;
- (void)setNotifications;
- (void)loadLatest;

@property(strong, nonatomic) IBOutlet UISegmentedControl *segmentTitle;
@property(strong, nonatomic) IBOutlet UIBarButtonItem *buttonMagnifying;
@property(strong, nonatomic) IBOutlet UIBarButtonItem *buttonMenu;

@end
