//
//  ItemCollectionViewController.m
//  EpicGlue
//
//  Created by Marek on 14/03/2015.
//  Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "ItemCollectionViewController.h"
#import "DataSource.h"
#import "ItemList.h"
#import "ItemListManager.h"
#import "CollectionViewCell.h"
#import "Settings.h"
#import "WebViewController.h"
#import "RightMenuViewController.h"
#import "ECSlidingViewController.h"
#import "UIViewController+ECSlidingViewController.h"
#import "AppDelegate.h"
#import "MBProgressHUD.h"
#import "Item.h"
#import "WYPopoverController.h"
#import "ArrowPopViewController.h"

@interface ItemCollectionViewController () <CollectionViewCellDelegate, UISplitViewControllerDelegate,MBProgressHUDDelegate,WYPopoverControllerDelegate,ArrowPopViewDelegate>
{
    UISplitViewController *splitViewController;
    ItemCollectionViewController *itemCollectionviewController;
    RightMenuViewController *rightViewController;
    AppDelegate *appdelegate;
    ItemCollectionViewController *itemCollectionView;
    MBProgressHUD *hud;
    WYPopoverController *popOver;
    NSURL *_url;
}
@end

@implementation ItemCollectionViewController {
@private
    NSTimer *_timer;
}

@synthesize itemListManager;

@synthesize timer = _timer;

#pragma mark ItemListManager

- (void)viewDidLoad
{
    [super viewDidLoad];

    appdelegate = (AppDelegate *) [[UIApplication sharedApplication] delegate];
    splitViewController = appdelegate.splitController;

    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad) {
        UIInterfaceOrientation orientation = [[UIApplication sharedApplication] statusBarOrientation];
        if (orientation == UIInterfaceOrientationPortrait || orientation == UIInterfaceOrientationPortraitUpsideDown)
        {
            // portrait
            splitViewController.preferredPrimaryColumnWidthFraction = 0.65;
            splitViewController.maximumPrimaryColumnWidth = splitViewController.view.frame.size.width;
        }
        else
        {
            // landscape
            splitViewController.preferredPrimaryColumnWidthFraction = 0.74;
            splitViewController.maximumPrimaryColumnWidth = splitViewController.view.frame.size.width;
        }
        self.navigationItem.rightBarButtonItem = nil;
    }
        [self.collectionView reloadData];

    {
        self.collectionView.autoresizingMask = UIViewAutoresizingFlexibleHeight | UIViewAutoresizingFlexibleWidth;
    }

    [self.collectionView registerNib:[UINib nibWithNibName:NSStringFromClass([CollectionViewCell class]) bundle:nil] forCellWithReuseIdentifier:NSStringFromClass([CollectionViewCell class])];

    self.itemListManager = [ItemListManager initWithDataSource:[DataSource instance]];
    [self.itemListManager.dataSource fetch];

    [self setNotifications];
    [MBProgressHUD showHUDAddedTo:self.collectionView animated:YES];
    hud.delegate = self;

    
    // Enter Foreground Method
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(refreshtime) name:UIApplicationWillEnterForegroundNotification object:Nil];
    // CRON
    //    self.timer = [NSTimer scheduledTimerWithTimeInterval:5
    //                                                      target:self
    //                                                selector:@selector(onTimer)
    //                                                    userInfo:nil
    //                                                     repeats:YES
    //    ];
}

- (void)viewDidAppear:(BOOL)animated
{
    [super viewDidAppear:animated];
    
    [self.collectionViewLayout invalidateLayout];
    [self.collectionView reloadData];
}

- (void)onTimer
{
    [self.itemListManager loadLater];
}

-(void)dealloc
{
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

#pragma mark - EnterForeground

-(void)refreshtime
{
    [self.collectionView reloadData];
    [self.collectionViewLayout invalidateLayout];
}


#pragma mark <UICollectionViewDataSource>

- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return [self.itemListManager.dataSource itemsCount];
}

// The cell that is returned must be retrieved from a call to -dequeueReusableCellWithReuseIdentifier:forIndexPath:
- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    // Load more if less then 20 items left
    if ([self.itemListManager.dataSource itemsCount] - 20 == indexPath.item) {
        [self.itemListManager loadEarlier];
    }
    // Cell
    CollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:NSStringFromClass([CollectionViewCell class]) forIndexPath:indexPath];

    cell.item = [self.itemListManager.dataSource itemAtIndex:indexPath.item];
    cell.delegate = self;
    cell.tag = indexPath.item;
    cell.buttonPlayVideo.tag = indexPath.item;
    cell.buttonArrow.tag = indexPath.item;
    cell.item = [self.itemListManager.dataSource itemAtIndex:indexPath.item];

    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didEndDisplayingCell:(UICollectionViewCell *)cell forItemAtIndexPath:(NSIndexPath *)indexPath
{
    Item *item = [self.itemListManager.dataSource itemAtIndex:indexPath.item];
    item.isRead = YES;
}

#pragma mark - CHTCollectionViewDelegateWaterfallLayout

- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath
{
    static CollectionViewCell *cell = nil;

    if (cell == nil) {
        cell = [[[NSBundle mainBundle] loadNibNamed:NSStringFromClass([CollectionViewCell class]) owner:nil options:nil] firstObject];
    }
    //Readjusting the cell according to orientation before calculating it's size;
    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad) {
        CGRect rect = cell.frame;
        rect.size.width = (self.view.frame.size.width - 40);
        cell.frame = rect;
    }
    else {
        if (UIInterfaceOrientationIsLandscape(self.interfaceOrientation)) {
            CGRect rect = cell.frame;
            rect.size.width = (self.view.frame.size.width - 40) ;
            cell.frame = rect;
        }
        else {
            CGRect rect = cell.frame;
            rect.size.width = self.collectionView.frame.size.width - 20;
            cell.frame = rect;
        }
    }
    cell.item = [self.itemListManager.dataSource itemAtIndex:indexPath.item];

    [cell.viewInternalContentView setNeedsLayout];
    [cell setNeedsLayout];
    [cell layoutIfNeeded];

    return cell.viewInternalContentView.frame.size;
}

- (void)willRotateToInterfaceOrientation:(UIInterfaceOrientation)toInterfaceOrientation duration:(NSTimeInterval)duration {

//    [super willRotateToInterfaceOrientation:toInterfaceOrientation duration:duration];

    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad) {

        if (UIInterfaceOrientationIsLandscape(toInterfaceOrientation))
        {
            splitViewController.preferredPrimaryColumnWidthFraction = 0.74;
            splitViewController.maximumPrimaryColumnWidth = splitViewController.view.frame.size.width;
            
        }
        else {
            splitViewController.preferredPrimaryColumnWidthFraction = 0.65;
            splitViewController.maximumPrimaryColumnWidth = splitViewController.view.frame.size.width;
        }
    }

    [self.collectionViewLayout invalidateLayout];
}

- (void)didRotateFromInterfaceOrientation:(UIInterfaceOrientation)fromInterfaceOrientation
{
    [self.collectionView reloadData];
}

#pragma mark - CollectionViewDelegate Method

- (void)clickedVideoPlay:(CollectionViewCell *)cell item:(Item *)item {
    item = [self.itemListManager.dataSource itemAtIndex:cell.tag];
    NSURL *urlVideo = [NSURL URLWithString:item.video];

    UINavigationController *navcontroller = (UINavigationController *) [self.storyboard instantiateViewControllerWithIdentifier:@"WebViewController"];
    NSArray *viewController = navcontroller.viewControllers;

    WebViewController *webController = [viewController firstObject];
    webController.webUrl = urlVideo;

    [self.navigationController presentViewController:navcontroller animated:YES completion:nil];
}

- (void)clickedURLLink:(NSURL *)url title:(NSString *)title {

    UINavigationController *navController = (UINavigationController *) [self.storyboard instantiateViewControllerWithIdentifier:@"WebViewController"];
    NSArray *viewController = navController.viewControllers;

    WebViewController *webController = [viewController firstObject];
    webController.webUrl = url;
    webController.strTitle = title;
    [self.navigationController presentViewController:navController animated:YES completion:nil];
}


-(void)clickedArrowDown:(CollectionViewCell *)cell url:(NSURL *)urlcell
{
    
    _url = urlcell;
ArrowPopViewController* arrowpopView = [[self storyboard]instantiateViewControllerWithIdentifier:NSStringFromClass([ArrowPopViewController class])];
    arrowpopView.delegate = self;
    
    arrowpopView.preferredContentSize = CGSizeMake(self.view.frame.size.width, 130);
    WYPopoverTheme *theme = [WYPopoverTheme theme];
    [theme setArrowHeight:10];
    [theme setArrowBase:20];
    [theme setFillTopColor:[UIColor whiteColor]];
    [theme setFillBottomColor:[UIColor whiteColor]];
    [theme setOverlayColor:[UIColor colorWithWhite:0 alpha:0.5]];
    
    popOver = [[WYPopoverController alloc] initWithContentViewController:arrowpopView];
    popOver.delegate = self;
    popOver.theme = theme;
    popOver.popoverLayoutMargins = UIEdgeInsetsMake(5, 5, 5, 5);
    popOver.wantsDefaultContentAppearance = NO;
    
    CGRect rect = [cell convertRect:cell.buttonArrow.frame toView:self.view];
    [popOver presentPopoverFromRect:rect
                             inView:self.view
           permittedArrowDirections:WYPopoverArrowDirectionUp|WYPopoverArrowDirectionDown
                           animated:YES
                            options:WYPopoverAnimationOptionFadeWithScale];
}

- (void)clickedSelectedIndex:(NSInteger)index
{
    switch (index) {
        case 0:
            NSLog(@"PIN");
            break;
        case 1:
        {
            UINavigationController *navController = (UINavigationController *) [self.storyboard instantiateViewControllerWithIdentifier:@"WebViewController"];
            NSArray *viewController = navController.viewControllers;
            
            WebViewController *webController = [viewController firstObject];
            webController.webUrl = _url;
            [self.navigationController presentViewController:navController animated:YES completion:nil];
        }
            break;
        case 2:
        {
            [[UIApplication sharedApplication] openURL:_url];
        }
            break;
        default:
            break;
    }

    [popOver dismissPopoverAnimated:YES];
}
#pragma mark - Notifications

- (void)setNotifications {
    [[NSNotificationCenter defaultCenter] addObserverForName:NewItemsNotification
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification) {
                                                      ItemList *itemList = notification.object;

                                                      [MBProgressHUD hideHUDForView:self.collectionView animated:YES];

                                                      [self.itemListManager.dataSource replaceItems:itemList];

                                                      [self.collectionView reloadData];
                                                  }];

    [[NSNotificationCenter defaultCenter] addObserverForName:NewerItemsAvailableNotification
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification) {
                                                      ItemList *itemList = notification.object;

                                                      [MBProgressHUD hideHUDForView:self.collectionView animated:YES];

                                                      [self.itemListManager.dataSource prependItems:itemList];

                                                      [self.collectionView reloadData];
                                                  }];

    [[NSNotificationCenter defaultCenter] addObserverForName:OlderItemsAvailableNotification
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification) {
                                                      ItemList *itemList = notification.object;
                                                      [self.itemListManager.dataSource appendItems:itemList];

                                                      [MBProgressHUD hideHUDForView:self.collectionView animated:YES];

                                                      [self.collectionView reloadData];
                                                  }];
}

#pragma mark - Menu Button Actions

- (IBAction)menuButton:(UIBarButtonItem *)sender
{
    if (self.slidingViewController.currentTopViewPosition == ECSlidingViewControllerTopViewPositionCentered)
    {
        [self.slidingViewController anchorTopViewToLeftAnimated:YES];
    }
    else {
        [self.slidingViewController resetTopViewAnimated:YES];
    }
}

#pragma mark - Actions

- (IBAction)segmentTitle:(UISegmentedControl *)sender {

}

- (IBAction)Buttonmagnifying:(UIBarButtonItem *)sender {
}




@end
