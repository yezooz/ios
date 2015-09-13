//
//  ItemCollectionViewController.m
//  EpicGlue
//
//  Created by Marek on 14/03/2015.
//  Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <CocoaLumberjack/DDLogMacros.h>
#import "ItemCollectionViewController.h"
#import "ItemList.h"
#import "ItemListManager.h"
#import "CollectionViewCell.h"
#import "Settings.h"
#import "WebViewController.h"
#import "RightMenuViewController.h"
#import "ECSlidingViewController.h"
#import "UIViewController+ECSlidingViewController.h"
#import "AppDelegate.h"
#import "WYPopoverController.h"
#import "ArrowPopViewController.h"
#import "ItemClient.h"
#import "HUDNotification.h"
#import "APIError.h"
#import "Media.h"
#import "Video.h"

@interface ItemCollectionViewController () <CollectionViewCellDelegate, UISplitViewControllerDelegate, WYPopoverControllerDelegate, ArrowPopViewDelegate> {
    UISplitViewController *splitViewController;
    ItemCollectionViewController *itemCollectionviewController;
    RightMenuViewController *rightViewController;
    AppDelegate *appdelegate;
    ItemCollectionViewController *itemCollectionView;
    WYPopoverController *popOver;

    UISwipeGestureRecognizer *swipeGestureRight;
    UISwipeGestureRecognizer *swipeGestureLeft;
    UISearchBar *searchBar;
    UIView *viewSearch;
    UIRefreshControl *refreshControl;
    CGRect rectButton;
    NSURL *_url;

    UIView *viewCell;

}
@end

@implementation ItemCollectionViewController {
@private
    NSTimer *_timer;
    BOOL _viewInTransition;
    CGFloat _lastContentOffset;
}

@synthesize timer = _timer;
@synthesize viewInTransition = _viewInTransition;
@synthesize lastContentOffset = _lastContentOffset;

#pragma mark ItemListManager

- (void)viewDidLoad {
    [super viewDidLoad];

    appdelegate = (AppDelegate *) [[UIApplication sharedApplication] delegate];
    splitViewController = appdelegate.splitController;

    viewCell = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 100, 50)];
    viewCell.hidden = YES;

    // SearchBar..
    {
        viewSearch = [[UIView alloc] initWithFrame:CGRectMake(0, -20, self.navigationController.view.frame.size.width, self.navigationController.navigationBar.frame.size.height + 20)];
        viewSearch.backgroundColor = [UIColor colorWithWhite:0.9 alpha:1];

        searchBar = [[UISearchBar alloc] initWithFrame:CGRectMake(10, 20, self.view.frame.size.width - 10, 44)];
        [viewSearch addSubview:searchBar];
        [searchBar setPlaceholder:@"Enter text here"];
        searchBar.barTintColor = viewSearch.backgroundColor;
        searchBar.layer.borderColor = viewSearch.backgroundColor.CGColor;
        searchBar.layer.borderWidth = 1;
        //        searchBar.layer.backgroundColor = [UIColor whiteColor].CGColor;
        [searchBar setTintColor:[UIColor colorWithRed:0.216 green:0.506 blue:0.690 alpha:1.000]];
        searchBar.delegate = self;
    }


    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad) {
        UIInterfaceOrientation orientation = [[UIApplication sharedApplication] statusBarOrientation];
        if (orientation == UIInterfaceOrientationPortrait || orientation == UIInterfaceOrientationPortraitUpsideDown) {
            // portrait
            splitViewController.preferredPrimaryColumnWidthFraction = 0.65;
            splitViewController.maximumPrimaryColumnWidth = splitViewController.view.frame.size.width;
        }
        else {
            // landscape
            splitViewController.preferredPrimaryColumnWidthFraction = 0.74;
            splitViewController.maximumPrimaryColumnWidth = splitViewController.view.frame.size.width;
        }
        self.navigationItem.rightBarButtonItem = nil;
    }

    {
        self.collectionView.autoresizingMask = UIViewAutoresizingFlexibleHeight | UIViewAutoresizingFlexibleWidth;
    }

    // Refresh Control
    {
        refreshControl = [[UIRefreshControl alloc] init];
        [self.collectionView addSubview:refreshControl];
        [refreshControl addTarget:self action:@selector(loadLatest) forControlEvents:UIControlEventValueChanged];
    }

    [self.collectionView registerNib:[UINib nibWithNibName:NSStringFromClass([CollectionViewCell class]) bundle:nil] forCellWithReuseIdentifier:NSStringFromClass([CollectionViewCell class])];
    
    [[ItemListManager instance] loadWithNotification:[[HUDNotification alloc] initWithView:self.collectionView]];

    [self setNotifications];

//    CRON
    self.timer = [NSTimer scheduledTimerWithTimeInterval:15
                                                      target:self
                                                selector:@selector(onTimer)
                                                    userInfo:nil
                                                     repeats:YES
    ];
};

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];

    [self.collectionViewLayout invalidateLayout];
    [self.collectionView reloadData];

    self.viewInTransition = FALSE;

//    DDLogInfo(@"viewDidAppear");
}

- (void)viewWillDisappear:(BOOL)animated {
    self.viewInTransition = TRUE;

//    DDLogInfo(@"viewWillDisappear");
}

- (void)onTimer {
    [self syncReadItems];

//    [self loadLatest];
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (void)scrollToTop {
    [self.collectionView scrollToItemAtIndexPath:[NSIndexPath indexPathForItem:0 inSection:0] atScrollPosition:UICollectionViewScrollPositionTop animated:NO];
}

- (void)refresh {
    [[ItemListManager instance] loadWithNotification:[[HUDNotification alloc] initWithView:self.collectionView]];
}

- (void)loadLatest {
    [refreshControl beginRefreshing];
    [[ItemListManager instance] loadEarlier];

    [refreshControl endRefreshing];
    [self.collectionView reloadData];
    [self.collectionViewLayout invalidateLayout];
}

- (void)reloadVisible {
    [UIView animateWithDuration:0 animations:^{
        [self.collectionView performBatchUpdates:^{
            [self.collectionView reloadItemsAtIndexPaths:[self.collectionView visibleCells]];
        } completion:nil];
    }];
}

- (void)syncReadItems {
    [[ItemListManager instance] syncReadItems];
}

#pragma mark <UICollectionViewDataSource>

- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    DDLogInfo(@"%d elements", [[[ItemListManager instance] currentItemList] count]);

    return [[[ItemListManager instance] currentItemList] count];
}

- (UIEdgeInsets)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout insetForSectionAtIndex:(NSInteger)section {
    return UIEdgeInsetsMake(5.0, 0.0, self.view.frame.size.height, 0.0);
}

// The cell that is returned must be retrieved from a call to -dequeueReusableCellWithReuseIdentifier:forIndexPath:
- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    // Cell
    CollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:NSStringFromClass([CollectionViewCell class]) forIndexPath:indexPath];

    cell.item = [[ItemListManager instance].currentItemList getItemAtIndex:indexPath.item];
    cell.delegate = self;
    cell.tag = indexPath.item;
    cell.buttonPlayVideo.tag = indexPath.item;
    cell.buttonArrow.tag = indexPath.item;
    cell.buttonAvatarName.tag = indexPath.item;
    cell.buttonServiceImage.tag = indexPath.row;

    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView willDisplayCell:(UICollectionViewCell *)cell forItemAtIndexPath:(NSIndexPath *)indexPath {
//    DDLogInfo(@"willDisplayCell %ld", (long)indexPath.row);
}

- (void)collectionView:(UICollectionView *)collectionView didEndDisplayingCell:(UICollectionViewCell *)cell forItemAtIndexPath:(NSIndexPath *)indexPath {
    // Load more if less then 30 items left
    if ([[ItemListManager instance].currentItemList count] - 30 == (int) indexPath.row) {
        [[ItemListManager instance] loadLater];
    }

    // Shredding
    if (self.viewInTransition) {
        DDLogDebug(@"IGNORED [T]");
        return;
    }

    if (self.lastContentOffset > self.collectionView.contentOffset.y) {
        DDLogDebug(@"IGNORED [OFFSET]");
        return;
    }

    DDLogDebug(@"didEndDisplayingCell %ld", (long) indexPath.row);

    Item *item = [[ItemListManager instance].currentItemList getItemAtIndex:(int) indexPath.row];
    DDLogInfo(@"Read %@", item.itemId);
    [[ItemListManager instance] addReadItem:item.itemId];
}

- (CGFloat)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout minimumLineSpacingForSectionAtIndex:(NSInteger)section {
    return 17;
}

#pragma mark - CHTCollectionViewDelegateWaterfallLayout

- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath {
    static CollectionViewCell *cell = nil;

    if (cell == nil) {
        cell = [[[NSBundle mainBundle] loadNibNamed:NSStringFromClass([CollectionViewCell class]) owner:nil options:nil] firstObject];
    }

    // Readjusting the cell according to orientation before calculating it's size;
    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad) {
        CGRect rect = cell.frame;
        rect.size.width = (self.view.frame.size.width - 40);
        cell.frame = rect;
    }
    else {
        if (UIInterfaceOrientationIsLandscape(self.interfaceOrientation)) {
            CGRect rect = cell.frame;
            rect.size.width = (self.view.frame.size.width - 40);
            cell.frame = rect;
        }
        else {
            CGRect rect = cell.frame;
            rect.size.width = self.collectionView.frame.size.width - 20;
            cell.frame = rect;
        }
    }

    cell.item = [[ItemListManager instance].currentItemList getItemAtIndex:indexPath.item];

    [cell.viewInternalContentView setNeedsLayout];
    [cell setNeedsLayout];
    [cell layoutIfNeeded];

    return cell.viewInternalContentView.frame.size;
}

- (void)willRotateToInterfaceOrientation:(UIInterfaceOrientation)toInterfaceOrientation duration:(NSTimeInterval)duration {

    //    [super willRotateToInterfaceOrientation:toInterfaceOrientation duration:duration];

    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad) {

        if (UIInterfaceOrientationIsLandscape(toInterfaceOrientation)) {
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

- (void)didRotateFromInterfaceOrientation:(UIInterfaceOrientation)fromInterfaceOrientation {
    [self.collectionView reloadData];
}

#pragma mark - CollectionViewDelegate Method

- (void)clickedVideoPlay:(CollectionViewCell *)cell item:(Item *)item {
    item = [[ItemListManager instance].currentItemList getItemAtIndex:cell.tag];
    Video *vid = [item.media largeVideo];

    NSURL *urlVideo = [NSURL URLWithString:vid.URL];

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

- (void)clickedHashtagAndMention:(NSString *)tagString {
    [self setShowSearchBar];
    searchBar.text = tagString;
}

- (void)clickAuthor:(NSString *)name {
    [self setShowSearchBar];
    searchBar.text = name;
}

- (void)clickedServiceName:(NSString *)service {
    [self setShowSearchBar];
    searchBar.text = service;
}

- (void)clickedArrowDown:(CollectionViewCell *)cell url:(NSURL *)urlcell {
    _url = urlcell;
    ArrowPopViewController *arrowPopView = [[self storyboard] instantiateViewControllerWithIdentifier:NSStringFromClass([ArrowPopViewController class])];
    arrowPopView.delegate = self;

    arrowPopView.preferredContentSize = CGSizeMake(self.view.frame.size.width, 155);
    WYPopoverTheme *theme = [WYPopoverTheme theme];
    [theme setArrowHeight:10];
    [theme setArrowBase:20];
    [theme setFillTopColor:[UIColor whiteColor]];
    [theme setFillBottomColor:[UIColor whiteColor]];
    [theme setOverlayColor:[UIColor colorWithWhite:0 alpha:0.5]];

    popOver = [[WYPopoverController alloc] initWithContentViewController:arrowPopView];
    popOver.delegate = self;
    popOver.theme = theme;
    popOver.popoverLayoutMargins = UIEdgeInsetsMake(5, 5, 5, 5);
    popOver.wantsDefaultContentAppearance = NO;

    rectButton = [cell convertRect:cell.buttonArrow.frame toView:self.view];
    [popOver presentPopoverFromRect:rectButton
                             inView:self.view
           permittedArrowDirections:WYPopoverArrowDirectionUp | WYPopoverArrowDirectionDown
                           animated:YES
                            options:WYPopoverAnimationOptionFadeWithScale];
}

#pragma mark - UIScrollViewDelegate

- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    if (self.lastContentOffset < scrollView.contentOffset.y) {
        self.lastContentOffset = scrollView.contentOffset.y;
    }
}

#pragma mark -  ArrowPopViewController Delegate method

- (void)clickedSelectedIndex:(NSInteger)index {
    switch (index) {
        case 0:
            DDLogInfo(@"PIN");
            break;
        case 1: {
                UINavigationController *navController = (UINavigationController *) [self.storyboard instantiateViewControllerWithIdentifier:@"WebViewController"];
                NSArray *viewController = navController.viewControllers;

                WebViewController *webController = [viewController firstObject];
                webController.webUrl = _url;
                [self.navigationController presentViewController:navController animated:YES completion:nil];
            }
            break;
        case 2: {
            DDLogInfo(@"Open URL");
            [[UIApplication sharedApplication] openURL:_url];
        }
            break;
        case 3: {
            DDLogInfo(@"Share");

            NSArray *activityItems = @[_url];
            NSArray *excludeActivities = @[UIActivityTypeAssignToContact, UIActivityTypeCopyToPasteboard, UIActivityTypePostToWeibo, UIActivityTypePrint, UIActivityTypeMessage, UIActivityTypePostToFacebook, UIActivityTypePostToFlickr];

            UIActivityViewController *activityController = [[UIActivityViewController alloc] initWithActivityItems:activityItems applicationActivities:nil];
            activityController.excludedActivityTypes = excludeActivities;

            if (UI_USER_INTERFACE_IDIOM() == UIUserInterfaceIdiomPhone) {
                [self presentViewController:activityController animated:YES completion:nil];
            }
            else {
                UIPopoverController *popUp = [[UIPopoverController alloc] initWithContentViewController:activityController];
                [popUp presentPopoverFromRect:rectButton inView:self.view permittedArrowDirections:UIPopoverArrowDirectionAny animated:YES];
            }
        }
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
                                                      DDLogInfo(@"NewItemsNotification");

                                                      self.viewInTransition = YES;

                                                      ItemList *itemList = [notification object];
                                                      [[ItemListManager instance] setCurrentItemList:itemList];

                                                      [refreshControl endRefreshing];

                                                      [self.collectionView reloadData];

                                                      if ([itemList count] > 0) {
                                                          [self scrollToTop];
                                                      }

                                                      self.lastContentOffset = 0;
                                                      self.viewInTransition = NO;
                                                  }];

    [[NSNotificationCenter defaultCenter] addObserverForName:NewerItemsAvailableNotification
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification) {
                                                      DDLogInfo(@"NewerItemsAvailableNotification");

                                                      ItemList *itemList = [notification object];
                                                      [[ItemListManager instance].currentItemList prependItems:itemList];

                                                      [refreshControl endRefreshing];

                                                      [self reloadVisible];
                                                  }];

    [[NSNotificationCenter defaultCenter] addObserverForName:OlderItemsAvailableNotification
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification) {
                                                      DDLogInfo(@"OlderItemsAvailableNotification");

                                                      ItemList *itemList = [notification object];
                                                      [[ItemListManager instance].currentItemList appendItems:itemList];

                                                      [refreshControl endRefreshing];

//                                                      [self reloadVisible];
                                                      [self.collectionView reloadData];
                                                  }];

    // Enter Foreground Method
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(refresh) name:UIApplicationWillEnterForegroundNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(syncReadItems) name:UIApplicationWillResignActiveNotification object:nil];
//    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(syncReadItems) name:UIApplicationWillTerminateNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserverForName:UIApplicationDidBecomeActiveNotification object:nil queue:nil usingBlock:^(NSNotification *note) {
        DDLogInfo(@"DidBecomeActiveNotification");
        self.viewInTransition = FALSE;
    }];
    [[NSNotificationCenter defaultCenter] addObserverForName:UIApplicationDidEnterBackgroundNotification object:nil queue:nil usingBlock:^(NSNotification *note) {
        DDLogInfo(@"DidEnterBackgroundNotification");
        self.viewInTransition = TRUE;
    }];
    [[NSNotificationCenter defaultCenter] addObserverForName:UIApplicationDidFinishLaunchingNotification object:nil queue:nil usingBlock:^(NSNotification *note) {
        DDLogInfo(@"DidFinishLaunchingNotification");
    }];
    [[NSNotificationCenter defaultCenter] addObserverForName:UIApplicationSignificantTimeChangeNotification object:nil queue:nil usingBlock:^(NSNotification *note) {
        DDLogInfo(@"SignificantTimeChangeNotification");
    }];
    [[NSNotificationCenter defaultCenter] addObserverForName:UIApplicationWillEnterForegroundNotification object:nil queue:nil usingBlock:^(NSNotification *note) {
        DDLogInfo(@"WillEnterForegroundNotification");
    }];
    [[NSNotificationCenter defaultCenter] addObserverForName:UIApplicationWillResignActiveNotification object:nil queue:nil usingBlock:^(NSNotification *note) {
        DDLogInfo(@"WillResignActiveNotification");
    }];
    [[NSNotificationCenter defaultCenter] addObserverForName:UIApplicationWillTerminateNotification object:nil queue:nil usingBlock:^(NSNotification *note) {
        DDLogInfo(@"WillTerminateNotification");
    }];
}

#pragma mark - Menu Button Actions

- (IBAction)menuButton:(UIBarButtonItem *)sender {
    if (self.slidingViewController.currentTopViewPosition == ECSlidingViewControllerTopViewPositionCentered) {
        [self.slidingViewController anchorTopViewToLeftAnimated:YES];
    }
    else {
        [self.slidingViewController resetTopViewAnimated:YES];
    }
}

#pragma mark - Actions

- (IBAction)segmentTitle:(UISegmentedControl *)sender {
    if (self.segmentTitle.selectedSegmentIndex == 2) {
        [self setShowSearchBar];
    }
    else {
        [self scrollToTop];
        [self hideSearchBar];

    }
}
- (IBAction)markAllAsRead:(id)sender {
    DDLogInfo(@"mark all");

    [[ItemListManager instance] readAll];
}

- (IBAction)ButtonSearch:(UIBarButtonItem *)sender {
    [self hideSearchBar];
    [self.collectionView reloadData];
}

- (void)setShowSearchBar {
    [UIView animateWithDuration:0.3 animations:^{

        self.segmentTitle.hidden = YES;
        viewSearch.hidden = NO;
        [searchBar becomeFirstResponder];
        [[self navigationController] setNavigationBarHidden:NO animated:YES];
        [self.navigationController.navigationBar addSubview:viewSearch];
    }];
}

- (void)hideSearchBar {
    [UIView animateWithDuration:0.3 animations:^{
        viewSearch.hidden = YES;
        self.segmentTitle.hidden = NO;


    }];
}

#pragma mark - SearchBarDelegate Method

- (void)searchBar:(UISearchBar *)searchBar textDidChange:(NSString *)searchText {
    NSPredicate *predicate = [NSPredicate predicateWithFormat:@"Any data CONTAINS[c] %@", searchText];
    DDLogInfo(@"STRING - %@", predicate);
    [self.collectionView reloadData];
}

- (void)searchBarTextDidBeginEditing:(UISearchBar *)searchBar {
    [searchBar setShowsCancelButton:YES animated:YES];

}

- (void)searchBarTextDidEndEditing:(UISearchBar *)searchBar {
    [searchBar setShowsCancelButton:NO animated:YES];
}

- (void)searchBarCancelButtonClicked:(UISearchBar *)searchBar {
    [self hideSearchBar];
    [searchBar resignFirstResponder];
}


@end
