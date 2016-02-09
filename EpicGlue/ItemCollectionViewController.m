//
//  ItemCollectionViewController.m
//  EpicGlue
//
//  Created by Marek on 14/03/2015.
//  Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <CocoaLumberjack/DDLogMacros.h>
#import <QuartzCore/QuartzCore.h>

#import "ItemCollectionViewController.h"
#import "ItemList.h"
#import "ItemManager.h"
#import "CollectionViewCell.h"
#import "Settings.h"
#import "WebViewController.h"
#import "ECSlidingViewController.h"
#import "UIViewController+ECSlidingViewController.h"
#import "AppDelegate.h"
#import "WYPopoverController.h"
#import "ArrowPopViewController.h"
#import "HUDNotification.h"
#import "Media.h"
#import "Video.h"
#import "SubscriptionManager.h"
#import "CurrentSession.h"
#import "ItemHashList.h"
#import "RightMenuViewController.h"


@interface ItemCollectionViewController () <CollectionViewCellDelegate, UISplitViewControllerDelegate, WYPopoverControllerDelegate, ArrowPopViewDelegate>
{
    AppDelegate *appdelegate;
    WYPopoverController *popOver;
    UIPopoverController *popUpIPad;
    UISearchBar *searchBarNav;
    UIView *viewSearch;
    UIRefreshControl *refreshControl;
    CGRect rectButton;
    CGRect rectButtonPopUPIPad;
    Item *_item;
    NSUInteger _index;
    
    BOOL isGlue,isTeeth;
    
    UIImageView *imageViewCrocodileTeeth,*imageViewGlude;
}

@property(strong, nonatomic) IBOutlet UIBarButtonItem *buttonMagnifying;
@property(strong, nonatomic) IBOutlet UIBarButtonItem *buttonMenu;
@property (strong, nonatomic) IBOutlet UIButton *unreadButton;
@property (strong, nonatomic) IBOutlet UIButton *gluedButton;

@property(nonatomic) NSTimer *timer;
@property(nonatomic) CGFloat lastContentOffset;

@end

@implementation ItemCollectionViewController

#pragma mark ItemListManager

- (void) viewDidLoad
{
    [super viewDidLoad];
    //navigation bar item
    {
        {
            imageViewGlude = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"glued"]];
            imageViewGlude.translatesAutoresizingMaskIntoConstraints = NO;
            [self.navigationController.navigationBar addSubview:imageViewGlude];

            NSLayoutConstraint *constraintLeading = [NSLayoutConstraint constraintWithItem:imageViewGlude attribute:NSLayoutAttributeLeading relatedBy:NSLayoutRelationEqual toItem:self.navigationController.navigationBar attribute:NSLayoutAttributeCenterX multiplier:1.0 constant:32];
            
            NSLog(@"%@",self.gluedButton);
            
            
            
            
            

            NSLayoutConstraint *constraintTop = [NSLayoutConstraint constraintWithItem:imageViewGlude attribute:NSLayoutAttributeTop relatedBy:NSLayoutRelationEqual toItem:self.navigationController.navigationBar attribute:NSLayoutAttributeBottom multiplier:1.0 constant:0];
            
            [self.navigationController.navigationBar addConstraints:@[constraintLeading,constraintTop]];
        }

        {
            UIView *crocodileTeethContainerView = [[UIView alloc] init];
            crocodileTeethContainerView.translatesAutoresizingMaskIntoConstraints = NO;
            crocodileTeethContainerView.layer.masksToBounds = YES;
            [self.navigationController.navigationBar addSubview:crocodileTeethContainerView];

            UIImage *image = [[UIImage imageNamed:@"tooth-img"] resizableImageWithCapInsets:UIEdgeInsetsZero resizingMode:UIImageResizingModeTile];
            //
            [[UIColor redColor] set];
            //
            imageViewCrocodileTeeth = [[UIImageView alloc]initWithImage:image];
            imageViewCrocodileTeeth.translatesAutoresizingMaskIntoConstraints = NO;
            
            imageViewCrocodileTeeth.tintColor = [UIColor redColor];
            
            
//            imageViewCrocodileTeeth.tintColor = [UIColor colorWithRed:255.0/256.0 green:229.0/256.0 blue:127.0/256.0 alpha:1.0];
            
            [crocodileTeethContainerView addSubview:imageViewCrocodileTeeth];

            //crocodileTeethContainerView
            {
                NSLayoutConstraint *constraintLeading = [NSLayoutConstraint constraintWithItem:crocodileTeethContainerView attribute:NSLayoutAttributeLeading relatedBy:NSLayoutRelationEqual toItem:self.navigationController.navigationBar attribute:NSLayoutAttributeLeading multiplier:1.0 constant:0];
                
                NSLayoutConstraint *constraintTrailing = [NSLayoutConstraint constraintWithItem:crocodileTeethContainerView attribute:NSLayoutAttributeTrailing relatedBy:NSLayoutRelationEqual toItem:self.navigationController.navigationBar attribute:NSLayoutAttributeTrailing multiplier:1.0 constant:0];
                
                NSLayoutConstraint *constraintTop = [NSLayoutConstraint constraintWithItem:crocodileTeethContainerView attribute:NSLayoutAttributeTop relatedBy:NSLayoutRelationEqual toItem:self.navigationController.navigationBar attribute:NSLayoutAttributeBottom multiplier:1.0 constant:0];
                
                NSLayoutConstraint *constraintHeight = [NSLayoutConstraint constraintWithItem:crocodileTeethContainerView attribute:NSLayoutAttributeHeight relatedBy:NSLayoutRelationEqual toItem:nil attribute:NSLayoutAttributeNotAnAttribute multiplier:1.0 constant:10];
                
                [crocodileTeethContainerView addConstraint:constraintHeight];
                [self.navigationController.navigationBar addConstraints:@[constraintLeading,constraintTrailing,constraintTop]];
            }

            //imageViewCrocodileTeeth
            {
                NSLayoutConstraint *constraintLeading = [NSLayoutConstraint constraintWithItem:imageViewCrocodileTeeth attribute:NSLayoutAttributeLeading relatedBy:NSLayoutRelationEqual toItem:crocodileTeethContainerView attribute:NSLayoutAttributeLeading multiplier:1.0 constant:-20];
                
                NSLayoutConstraint *constraintTrailing = [NSLayoutConstraint constraintWithItem:imageViewCrocodileTeeth attribute:NSLayoutAttributeTrailing relatedBy:NSLayoutRelationEqual toItem:crocodileTeethContainerView attribute:NSLayoutAttributeTrailing multiplier:1.0 constant:20];
                
                NSLayoutConstraint *constraintTop = [NSLayoutConstraint constraintWithItem:imageViewCrocodileTeeth attribute:NSLayoutAttributeTop relatedBy:NSLayoutRelationEqual toItem:crocodileTeethContainerView attribute:NSLayoutAttributeTop multiplier:1.0 constant:0];
                
                NSLayoutConstraint *constraintBottom = [NSLayoutConstraint constraintWithItem:imageViewCrocodileTeeth attribute:NSLayoutAttributeBottom relatedBy:NSLayoutRelationEqual toItem:crocodileTeethContainerView attribute:NSLayoutAttributeBottom multiplier:1.0 constant:0];
                
                [crocodileTeethContainerView addConstraints:@[constraintLeading,constraintTrailing,constraintTop,constraintBottom]];
            }
        }

        //Initial selection
        {
            if ([[CurrentSession instance] selectedTopBarOption] == 0)
            {
                imageViewGlude.hidden = YES;
                imageViewCrocodileTeeth.hidden = NO;
                
                isGlue = NO;
                isTeeth = YES;
                [self.gluedButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
                [self.unreadButton setTitleColor:[UIColor colorWithRed:255.0/256.0 green:229.0/256.0 blue:127.0/256.0 alpha:1.0] forState:UIControlStateNormal];
                self.unreadButton.userInteractionEnabled=NO;
                self.gluedButton.userInteractionEnabled=YES;
                
                [ItemManager instance].selectedTab = Unread;
                
                [[ItemManager instance] loadWithNotification:[[HUDNotification alloc] initWithView:[[[[[UIApplication sharedApplication] delegate] window] rootViewController] view]]];
            }
            else
            {
                imageViewGlude.hidden = NO;
                imageViewCrocodileTeeth.hidden = YES;
                
                isGlue = YES;
                isTeeth = NO;
                
                [self.unreadButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
                [self.gluedButton setTitleColor:[UIColor colorWithRed:255.0/256.0 green:229.0/256.0 blue:127.0/256.0 alpha:1.0] forState:UIControlStateNormal];
                self.unreadButton.userInteractionEnabled=YES;
                self.gluedButton.userInteractionEnabled=NO;
                
                [ItemManager instance].selectedTab = Glued;
                
                [[ItemManager instance] loadWithNotification:[[HUDNotification alloc] initWithView:[[[[[UIApplication sharedApplication] delegate] window] rootViewController] view]]];
            }
        }
    }

    appdelegate = (AppDelegate *) [[UIApplication sharedApplication] delegate];

    // SearchBar..
    {
        viewSearch = [[UIView alloc] initWithFrame:CGRectMake(0, -20, self.navigationController.navigationBar.frame.size.width, self.navigationController.navigationBar.frame.size.height + 20)];
        viewSearch.autoresizingMask = UIViewAutoresizingFlexibleHeight | UIViewAutoresizingFlexibleWidth;
        viewSearch.backgroundColor = [UIColor colorWithWhite:0.9 alpha:1];

        searchBarNav = [[UISearchBar alloc] initWithFrame:CGRectMake(10, 20, viewSearch.frame.size.width - 10, 44)];
        searchBarNav.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        [searchBarNav setPlaceholder:@"Enter text here"];
        searchBarNav.barTintColor = viewSearch.backgroundColor;
        searchBarNav.layer.borderColor = viewSearch.backgroundColor.CGColor;
        searchBarNav.layer.borderWidth = 1;
        //        searchBar.layer.backgroundColor = [UIColor whiteColor].CGColor;
        [searchBarNav setTintColor:[UIColor colorWithRed:0.216 green:0.506 blue:0.690 alpha:1.000]];
        searchBarNav.delegate = self;
        [viewSearch addSubview:searchBarNav];

        viewSearch.hidden = YES;
        [self.navigationController.navigationBar addSubview:viewSearch];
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

    [self setNotifications];

//    [[ItemManager instance] loadWithNotification:[[HUDNotification alloc] initWithView:self.collectionView]];

    self.timer = [NSTimer scheduledTimerWithTimeInterval:15
                                                  target:self
                                                selector:@selector(onTimer)
                                                userInfo:nil
                                                 repeats:YES
    ];

    rectButtonPopUPIPad = CGRectMake(445, 100, 10, 10);
    [popOver presentPopoverFromRect:rectButtonPopUPIPad
                             inView:self.view
           permittedArrowDirections:WYPopoverArrowDirectionNone
                           animated:YES
                            options:WYPopoverAnimationOptionFadeWithScale];
    
    // View Shadow
//    self.view.layer.shadowOpacity = 1.0f;
//    self.view.layer.shadowRadius = 50.0f;
//    self.view.layer.shadowColor = [UIColor redColor].CGColor;
    
}

////new code of show crocodileTeeth and show image
- (void)viewDidLayoutSubviews
{
    [super viewDidLayoutSubviews];
    
    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPhone)
    {
        appdelegate.slidingController.anchorLeftRevealAmount=appdelegate.slidingController.view.frame.size.width-(appdelegate.slidingController.view.frame.size.width/4);
    }
}
-(void)resizeGlue
{
    [self.view setNeedsLayout];
    [self.navigationController.navigationBar setNeedsLayout];
    [self.view layoutIfNeeded];
    [self.navigationController.navigationBar layoutIfNeeded];
    
    float i =self.gluedButton.frame.origin.x;
    
    NSLayoutConstraint *constraintLeading = [NSLayoutConstraint constraintWithItem:imageViewGlude attribute:NSLayoutAttributeLeading relatedBy:NSLayoutRelationEqual toItem:self.navigationController.navigationBar attribute:NSLayoutAttributeCenterX multiplier:1.0 constant:i+10];
    
    NSLog(@"%@",self.gluedButton);
    
    NSLayoutConstraint *constraintTop = [NSLayoutConstraint constraintWithItem:imageViewGlude attribute:NSLayoutAttributeTop relatedBy:NSLayoutRelationEqual toItem:self.navigationController.navigationBar attribute:NSLayoutAttributeBottom multiplier:1.0 constant:0];
     [self.navigationController.navigationBar addConstraints:@[constraintLeading,constraintTop]];

}
/////end

- (void) viewWillAppear:(BOOL)animated
{
    [super viewWillAppear:animated];

    // For Orientation.
    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad)
    {
        UIInterfaceOrientation orientation = [[UIApplication sharedApplication] statusBarOrientation];
        if (orientation == UIInterfaceOrientationPortrait || orientation == UIInterfaceOrientationPortraitUpsideDown)
        {
            // portrait
            self.splitViewController.preferredPrimaryColumnWidthFraction = 0.65;
            self.splitViewController.maximumPrimaryColumnWidth = self.splitViewController.view.frame.size.width;
        }
        else
        {
            //  landscape
            self.splitViewController.preferredPrimaryColumnWidthFraction = 0.74;
            self.splitViewController.maximumPrimaryColumnWidth = self.splitViewController.view.frame.size.width;
        }
        self.navigationItem.rightBarButtonItem = nil;
    }
    

    [self.collectionView reloadData];
}

- (void) onTimer
{
    [self syncReadItems];

    [[SubscriptionManager instance] fetchCounters];
}

- (void) dealloc
{
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (void) scrollToTop
{
    [self.collectionView scrollToItemAtIndexPath:[NSIndexPath indexPathForItem:0 inSection:0] atScrollPosition:UICollectionViewScrollPositionTop animated:NO];
}

- (void) refresh
{
    [[ItemManager instance] loadWithNotification:[[HUDNotification alloc] initWithView:self.collectionView]];
}

- (void) loadLatest
{
    [refreshControl beginRefreshing];
    [[ItemManager instance] loadEarlier];
}

- (void) syncReadItems
{
    [[ItemManager instance] syncReadItems];
}

#pragma mark <UICollectionViewDataSource>

- (NSInteger) numberOfSectionsInCollectionView:(UICollectionView *)collectionView
{
    return 1;
}

- (NSInteger) collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section
{
//    DDLogDebug(@"currentItemList count = %ld", (long)[[[ItemManager instance] currentItemList] count]);
    return [[[ItemManager instance] currentItemList] count];
}

- (UIEdgeInsets) collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout insetForSectionAtIndex:(NSInteger)section
{
    return UIEdgeInsetsMake(5.0, 0.0, self.view.frame.size.height, 0.0);
}

// The cell that is returned must be retrieved from a call to -dequeueReusableCellWithReuseIdentifier:forIndexPath:
- (UICollectionViewCell *) collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath
{
    // Cell
    CollectionViewCell *cell = (CollectionViewCell *) [collectionView dequeueReusableCellWithReuseIdentifier:NSStringFromClass([CollectionViewCell class]) forIndexPath:indexPath];

    cell.item = [[ItemManager instance].currentItemList getItemAtIndex:indexPath.item];
    cell.delegate = self;
    cell.tag = indexPath.item;
    cell.buttonPlayVideo.tag = indexPath.item;
    cell.buttonArrow.tag = indexPath.item;
    cell.buttonAvatarName.tag = indexPath.item;
    cell.buttonServiceImage.tag = indexPath.item;

    return cell;
}

- (void) collectionView:(UICollectionView *)collectionView didEndDisplayingCell:(UICollectionViewCell *)cell forItemAtIndexPath:(NSIndexPath *)indexPath
{
    dispatch_async(dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0), ^
    {
        // Load more if less then X items left
        // TODO: Fix bug first that is causing view to constantly reload itself
//        if ([[ItemManager instance].currentItemList count] - LoadMoreWhenLessThan == (int) indexPath.row) {
//            [[ItemManager instance] loadLater];
//        }

        if (self.lastContentOffset > self.collectionView.contentOffset.y)
        {
            return;
        }

        Item *item = [[ItemManager instance].currentItemList getItemAtIndex:(int) indexPath.row];

        DDLogInfo(@"Read %@", item.itemId);

        [[ItemManager instance] addReadItem:item];
    });
}

- (CGFloat) collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout minimumLineSpacingForSectionAtIndex:(NSInteger)section
{
    return 17;
}

#pragma mark - CHTCollectionViewDelegateWaterfallLayout

- (CGSize) collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath
{
    static CollectionViewCell *cell = nil;

    if (cell == nil)
    {
        cell = [[[NSBundle mainBundle] loadNibNamed:NSStringFromClass([CollectionViewCell class]) owner:nil options:nil] firstObject];
    }

    // Readjusting the cell according to orientation before calculating it's size;
    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad)
    {
        CGRect rect = cell.frame;
        rect.size.width = (self.view.frame.size.width - 40);
        cell.frame = rect;
    }
    else
    {
        if (self.view.bounds.size.width > self.view.bounds.size.height)
        {
            CGRect rect = cell.frame;
            rect.size.width = (self.view.frame.size.width - 40);
            cell.frame = rect;
        } else
        {
            CGRect rect = cell.frame;
            rect.size.width = self.collectionView.frame.size.width - 20;
            cell.frame = rect;
        }
    }

    cell.item = [[ItemManager instance].currentItemList getItemAtIndex:indexPath.item];

    [cell.viewInternalContentView setNeedsLayout];
    [cell setNeedsLayout];
    [cell layoutIfNeeded];

    return cell.viewInternalContentView.frame.size;
}

- (void) willRotateToInterfaceOrientation:(UIInterfaceOrientation)toInterfaceOrientation duration:(NSTimeInterval)duration
{
    //    [super willRotateToInterfaceOrientation:toInterfaceOrientation duration:duration];
    
    [self resizeGlue];
        if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad)
    {
        if (UIInterfaceOrientationIsLandscape(toInterfaceOrientation))
        {
            self.splitViewController.preferredPrimaryColumnWidthFraction = 0.74;
            self.splitViewController.maximumPrimaryColumnWidth = self.splitViewController.view.frame.size.width;
        }
        else
        {
            self.splitViewController.preferredPrimaryColumnWidthFraction = 0.65;
            self.splitViewController.maximumPrimaryColumnWidth = self.splitViewController.view.frame.size.width;
        }
    }
    [self.collectionViewLayout invalidateLayout];
}

- (void) didRotateFromInterfaceOrientation:(UIInterfaceOrientation)fromInterfaceOrientation
{
    [self.collectionView reloadData];

    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad)
    {
        UIInterfaceOrientation orientation = [[UIApplication sharedApplication] statusBarOrientation];
        if (orientation == UIInterfaceOrientationPortrait || orientation == UIDeviceOrientationPortraitUpsideDown)
        {
            // portrait
            rectButtonPopUPIPad = CGRectMake(445, 100, 10, 10);
        }
        else
        {
            //             landscape
            rectButtonPopUPIPad = CGRectMake(700, 100, 10, 10);
        }
    }
}

#pragma mark - CollectionViewDelegate Method

- (void) clickedVideoPlay:(CollectionViewCell *)cell item:(Item *)item
{
    item = [[ItemManager instance].currentItemList getItemAtIndex:cell.tag];
    Video *vid = [item.media largeVideo];

    NSURL *urlVideo = [NSURL URLWithString:vid.URL];

    UINavigationController *navcontroller = (UINavigationController *) [self.storyboard instantiateViewControllerWithIdentifier:@"WebViewController"];
    NSArray *viewController = navcontroller.viewControllers;

    WebViewController *webController = [viewController firstObject];
    webController.webUrl = urlVideo;

    [self.navigationController presentViewController:navcontroller animated:YES completion:nil];
}

- (void) clickedURLLink:(NSURL *)url title:(NSString *)title
{
    UINavigationController *navController = (UINavigationController *) [self.storyboard instantiateViewControllerWithIdentifier:@"WebViewController"];
    NSArray *viewController = navController.viewControllers;

    WebViewController *webController = [viewController firstObject];
    webController.webUrl = url;
    webController.strTitle = title;
    [self.navigationController presentViewController:navController animated:YES completion:nil];
}

- (void) clickedHashtagAndMention:(NSString *)tagString
{
    [self setShowSearchBar];
    searchBarNav.text = tagString;
}

- (void) clickAuthor:(NSString *)name
{
    [self setShowSearchBar];
    searchBarNav.text = name;
}

- (void) clickedServiceName:(NSString *)service
{
    [self setShowSearchBar];
    searchBarNav.text = service;
}

- (void) clickedArrowDown:(CollectionViewCell *)cell
{
    _item = cell.item;

    ArrowPopViewController *arrowPopView = (ArrowPopViewController *) [[self storyboard] instantiateViewControllerWithIdentifier:NSStringFromClass([ArrowPopViewController class])];
    arrowPopView.delegate = self;

    arrowPopView.preferredContentSize = CGSizeMake(250, 115);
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
- (void) clickedAtBottomMenu:(CollectionViewCell *)cell isOpen:(BOOL)isOpen
{
    NSLog(@"LOAD ");
//    [self.collectionView reloadData];
    [self.collectionViewLayout invalidateLayout];

}

#pragma mark - UIScrollViewDelegate

- (void) scrollViewDidScroll:(UIScrollView *)scrollView
{
    if (self.lastContentOffset < scrollView.contentOffset.y)
    {
        self.lastContentOffset = scrollView.contentOffset.y;
    }
    
    
}

#pragma mark new code for glue it action
- (void)  gluedCodeButtonAction:(CollectionViewCell *)cell
{
    if ([ItemManager instance].selectedTab == Glued)
    {
//        DDLogInfo(@"UNPIN");
        
        [self.collectionView performBatchUpdates:^
         {
             NSUInteger i = [[ItemManager instance].currentItemList findIndex:cell.item];
             
             [[ItemManager instance].currentItemList removeItemAtIndex:i];
             NSIndexPath *indexPath = [NSIndexPath indexPathForRow:i inSection:0];
             [self.collectionView deleteItemsAtIndexPaths:@[indexPath]];
         }                             completion:^(BOOL finished)
         {
             
         }];
        [[ItemManager instance] unpinItem:cell.item];
        
    }
    else
    {
//        DDLogInfo(@"PIN");
        
        [self.collectionView performBatchUpdates:^
         {
             NSUInteger i = [[ItemManager instance].currentItemList findIndex:cell.item];
             
             [[ItemManager instance].currentItemList removeItemAtIndex:i];
             NSIndexPath *indexPath = [NSIndexPath indexPathForRow:i inSection:0];
             [self.collectionView deleteItemsAtIndexPaths:@[indexPath]];
         }                             completion:^(BOOL finished)
         {
             
         }];
        
        [[ItemManager instance] addReadItem:cell.item];
        [[ItemManager instance] pinItem:cell.item];
    }
}

#pragma mark -  ArrowPopViewController Delegate method

- (void) clickedSelectedIndex:(NSInteger)index
{
    switch (index)
    {
        case 0:
        {
            if ([ItemManager instance].selectedTab == Glued)
            {
                DDLogInfo(@"UNPIN");

                [self.collectionView performBatchUpdates:^
                {
                    NSUInteger i = [[ItemManager instance].currentItemList findIndex:_item];

                    [[ItemManager instance].currentItemList removeItemAtIndex:i];
                    NSIndexPath *indexPath = [NSIndexPath indexPathForRow:i inSection:0];
                    [self.collectionView deleteItemsAtIndexPaths:@[indexPath]];
                }                             completion:^(BOOL finished)
                {

                }];
                [[ItemManager instance] unpinItem:_item];

            } else
            {
                DDLogInfo(@"PIN");

                [self.collectionView performBatchUpdates:^
                {
                    NSUInteger i = [[ItemManager instance].currentItemList findIndex:_item];

                    [[ItemManager instance].currentItemList removeItemAtIndex:i];
                    NSIndexPath *indexPath = [NSIndexPath indexPathForRow:i inSection:0];
                    [self.collectionView deleteItemsAtIndexPaths:@[indexPath]];
                }                             completion:^(BOOL finished)
                {

                }];

                [[ItemManager instance] addReadItem:_item];
                [[ItemManager instance] pinItem:_item];
            }
        }
            break;
        case 1:
        {
//            UINavigationController *navController = (UINavigationController *) [self.storyboard instantiateViewControllerWithIdentifier:@"WebViewController"];
//            NSArray *viewController = navController.viewControllers;
//
//            WebViewController *webController = [viewController firstObject];
//            webController.webUrl = [[NSURL alloc] initWithString:_item.url];
//            [self.navigationController presentViewController:navController animated:YES completion:nil];
            DDLogInfo(@"Open URL");
            [[UIApplication sharedApplication] openURL:[[NSURL alloc] initWithString:_item.url]];

//        }
//            break;
//        case 2: {
//            DDLogInfo(@"Open URL");
//            [[UIApplication sharedApplication] openURL:[[NSURL alloc] initWithString:_item.url]];
        }
            break;
        case 2:
        {
            DDLogInfo(@"Share");

            NSArray *activityItems = @[_item.url];
            NSArray *excludeActivities = @[UIActivityTypeAssignToContact, UIActivityTypeCopyToPasteboard, UIActivityTypePostToWeibo, UIActivityTypePrint, UIActivityTypeMessage, UIActivityTypePostToFacebook, UIActivityTypePostToFlickr];

            UIActivityViewController *activityController = [[UIActivityViewController alloc] initWithActivityItems:activityItems applicationActivities:nil];
            activityController.excludedActivityTypes = excludeActivities;

            if (UI_USER_INTERFACE_IDIOM() == UIUserInterfaceIdiomPhone)
            {
                [self presentViewController:activityController animated:YES completion:nil];
            }
            else
            {
                UIPopoverController *popUp = [[UIPopoverController alloc] initWithContentViewController:activityController];
                [popUp presentPopoverFromRect:rectButton inView:self.view permittedArrowDirections:UIPopoverArrowDirectionAny animated:YES];
            }

        }
        default:
            break;
    }
    [popUpIPad dismissPopoverAnimated:YES];
    [popOver dismissPopoverAnimated:YES];
}
#pragma mark - ShareButton Action
-(void)actionForShareButton:(CollectionViewCell *)cell
{
    
    NSArray *activityItems = @[cell.item.url];
    NSArray *excludeActivities = @[UIActivityTypeAssignToContact, UIActivityTypeCopyToPasteboard, UIActivityTypePostToWeibo, UIActivityTypePrint, UIActivityTypeMessage, UIActivityTypePostToFacebook, UIActivityTypePostToFlickr];
    
    UIActivityViewController *activityController = [[UIActivityViewController alloc] initWithActivityItems:activityItems applicationActivities:nil];
    activityController.excludedActivityTypes = excludeActivities;
    
    if (UI_USER_INTERFACE_IDIOM() == UIUserInterfaceIdiomPhone)
    {
        [self presentViewController:activityController animated:YES completion:nil];
    }
    else
    {
        UIPopoverController *popUp = [[UIPopoverController alloc] initWithContentViewController:activityController];
        [popUp presentPopoverFromRect:rectButton inView:self.view permittedArrowDirections:UIPopoverArrowDirectionAny animated:YES];
    }

}
#pragma mark - Notifications

- (void) setNotifications
{
    [[NSNotificationCenter defaultCenter] addObserverForName:NewItemsNotification
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification)
                                                  {
                                                      DDLogInfo(@"%@", NewItemsNotification);

                                                      ItemList *itemList = [notification object];
                                                      [[ItemManager instance] setCurrentItemList:itemList];

                                                      [refreshControl endRefreshing];

                                                      [self.collectionView reloadData];

//                                                      DDLogDebug(@"Got %d items", (int)[itemList count]);

                                                      if ([itemList count] > 0)
                                                      {
                                                          [self scrollToTop];
                                                      }

                                                      self.lastContentOffset = 0;
                                                  }];

    [[NSNotificationCenter defaultCenter] addObserverForName:NewerItemsAvailableNotification
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification)
                                                  {
                                                      DDLogInfo(@"%@", NewerItemsAvailableNotification);

                                                      ItemList *itemList = [notification object];
                                                      [[ItemManager instance].currentItemList prependItems:itemList];

                                                      [refreshControl endRefreshing];

                                                      [self.collectionView reloadData];
                                                  }];

    [[NSNotificationCenter defaultCenter] addObserverForName:OlderItemsAvailableNotification
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification)
                                                  {
                                                      DDLogInfo(@"%@", OlderItemsAvailableNotification);

                                                      ItemList *itemList = [notification object];
                                                      [[ItemManager instance].currentItemList appendItems:itemList];

                                                      [refreshControl endRefreshing];

                                                      [self.collectionView reloadData];
                                                  }];

    // Enter Foreground Method
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(syncReadItems) name:UIApplicationWillResignActiveNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(syncReadItems) name:UIApplicationWillTerminateNotification object:nil];

    [[NSNotificationCenter defaultCenter] addObserverForName:UIApplicationWillEnterForegroundNotification object:nil queue:nil usingBlock:^(NSNotification *note)
    {
        DDLogInfo(@"UIApplicationWillEnterForegroundNotification");
    }];

    [[NSNotificationCenter defaultCenter] addObserverForName:UIApplicationDidBecomeActiveNotification object:nil queue:nil usingBlock:^(NSNotification *note)
    {
        DDLogInfo(@"UIApplicationDidBecomeActiveNotification");

        if ([[[ItemManager instance] currentItemList] count] > 0)
        {
            [self refresh];
            [self scrollToTop];
        }
    }];

    [[NSNotificationCenter defaultCenter] addObserverForName:UIApplicationDidEnterBackgroundNotification object:nil queue:nil usingBlock:^(NSNotification *note)
    {
        DDLogInfo(@"UIApplicationDidEnterBackgroundNotification");
    }];

    [[NSNotificationCenter defaultCenter] addObserverForName:UIApplicationWillResignActiveNotification object:nil queue:nil usingBlock:^(NSNotification *note)
    {
        DDLogInfo(@"UIApplicationWillResignActiveNotification");

        [[CurrentSession instance] setReadItemIds:[[[ItemManager instance] readItems] getList]];

        [self syncReadItems];
    }];
}

#pragma mark - Menu Button Actions

- (IBAction)menuButton:(UIBarButtonItem *)sender
{
   
    if (self.slidingViewController.currentTopViewPosition == ECSlidingViewControllerTopViewPositionCentered)
    {
        [self.slidingViewController anchorTopViewToLeftAnimated:YES];
    }
    else
    {
        [self.slidingViewController resetTopViewAnimated:YES];
    }
}

#pragma mark - Actions
- (IBAction)unReadButtonAction:(UIButton*)sender
{
    imageViewGlude.hidden = YES;
    imageViewCrocodileTeeth.hidden = NO;

    isGlue = NO;
    isTeeth = YES;
    [self.gluedButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    [self.unreadButton setTitleColor:[UIColor colorWithRed:255.0/256.0 green:229.0/256.0 blue:127.0/256.0 alpha:1.0] forState:UIControlStateNormal];
    self.unreadButton.userInteractionEnabled=NO;
     self.gluedButton.userInteractionEnabled=YES;
    
    [[CurrentSession instance] setSelectedTopBarOption:(NSUInteger)0];
    
    [self hideSearchBar];
    [ItemManager instance].selectedTab = Unread;
    
    [[ItemManager instance] loadWithNotification:[[HUDNotification alloc] initWithView:[[[[[UIApplication sharedApplication] delegate] window] rootViewController] view]]];

}
- (IBAction)gluedButtonAction:(UIButton*)sender
{
    imageViewGlude.hidden = NO;
    imageViewCrocodileTeeth.hidden = YES;

    isGlue = YES;
    isTeeth = NO;
    
    [self.unreadButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    [self.gluedButton setTitleColor:[UIColor colorWithRed:255.0/256.0 green:229.0/256.0 blue:127.0/256.0 alpha:1.0] forState:UIControlStateNormal];
     self.unreadButton.userInteractionEnabled=YES;
     self.gluedButton.userInteractionEnabled=NO;
     
    [[CurrentSession instance] setSelectedTopBarOption:(NSUInteger)1];
    
    [self hideSearchBar];
    [ItemManager instance].selectedTab = Glued;
    
    [[ItemManager instance] loadWithNotification:[[HUDNotification alloc] initWithView:[[[[[UIApplication sharedApplication] delegate] window] rootViewController] view]]];
}

- (IBAction)markAllAsRead:(id)sender
{

    UIAlertController *alertController = [UIAlertController alertControllerWithTitle:@"Confirmation" message:@"Mark all as read" preferredStyle:UIAlertControllerStyleAlert];

    UIAlertAction *okAction = [UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action)
    {
        [[ItemManager instance] readAll];
    }];

    UIAlertAction *cancelAction = [UIAlertAction actionWithTitle:@"Cancel" style:UIAlertActionStyleCancel handler:^(UIAlertAction *action)
    {
        NSLog(@"Cancel");
    }];

    [alertController addAction:okAction];
    [alertController addAction:cancelAction];
    [self presentViewController:alertController animated:YES completion:nil];

}

- (IBAction)ButtonSearch:(UIBarButtonItem *)sender
{
    [self hideSearchBar];
    [self.collectionView reloadData];
}

- (void) setShowSearchBar
{
    [UIView animateWithDuration:0.3 animations:^
    {
        viewSearch.hidden = NO;
        _buttonMenu.enabled = NO;
        [searchBarNav becomeFirstResponder];
        [[self navigationController] setNavigationBarHidden:NO animated:YES];
    }];
    self.navigationItem.rightBarButtonItem = nil;
    self.navigationItem.leftBarButtonItem = nil;

}

- (void) hideSearchBar
{
    [UIView animateWithDuration:0.3 animations:^
    {
        viewSearch.hidden = YES;
        _buttonMagnifying.enabled = YES;
        _buttonMenu.enabled = YES;

    }];

    if (UI_USER_INTERFACE_IDIOM() == UIUserInterfaceIdiomPad)
    {
        self.navigationItem.leftBarButtonItem = _buttonMagnifying;
    }
    else
    {
        self.navigationItem.rightBarButtonItem = _buttonMenu;
        self.navigationItem.leftBarButtonItem = _buttonMagnifying;
    }
}

#pragma mark - SearchBarDelegate Method

- (void) searchBar:(UISearchBar *)searchBar textDidChange:(NSString *)searchText
{
    NSPredicate *predicate = [NSPredicate predicateWithFormat:@"Any data CONTAINS[c] %@", searchText];
    DDLogInfo(@"STRING - %@", predicate);
    [self.collectionView reloadData];
}

- (void) searchBarTextDidBeginEditing:(UISearchBar *)searchBar
{
    [searchBar setShowsCancelButton:YES animated:YES];
}

- (void) searchBarTextDidEndEditing:(UISearchBar *)searchBar
{
    [searchBar setShowsCancelButton:NO animated:YES];
}

- (void) searchBarCancelButtonClicked:(UISearchBar *)searchBar
{
    [self hideSearchBar];
    [searchBar resignFirstResponder];
}
@end
