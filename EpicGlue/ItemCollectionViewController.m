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
#import "Image.h"
#import "Video.h"
#import "SubscriptionManager.h"
#import "CurrentSession.h"
#import "ItemHashList.h"
#import "RightMenuViewController.h"
#import "ItemColors.h"
#import "Item.h"
#import "UIImage+Color.h"
#import "TTTAttributedLabel.h"
#import "NSDate+TimeAgo.h"
#import "EmptyViewCell.h"

#import "PlanCollectionViewCell.h"

@interface ItemCollectionViewController () <CollectionViewCellDelegate, UISplitViewControllerDelegate, WYPopoverControllerDelegate, ArrowPopViewDelegate,EmptyCellDelegate,RightViewControllerDelegate>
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
    BOOL isSelectedArrow;
    BOOL isGlue,isTeeth, isPlanSelected;
     int scrolledInt;
    
    UIImageView *imageViewCrocodileTeeth,*imageViewGlude;
    NSArray *planArray;
    
    NSMutableDictionary *dictExpanded;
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
    isSelectedArrow = NO;
//    isPlanSelected = YES;
    
    [[NSNotificationCenter defaultCenter]addObserver:self selector:@selector(clickedOnUpgrade) name:@"UpgradeNotify" object:nil];

    dictExpanded = [[NSMutableDictionary alloc] init];

    //navigation bar item
    {
        {
            imageViewGlude = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"glued"]];
            imageViewGlude.tintColor =[UIColor colorWithRed:5.0/255.0 green:195.0/255.0 blue:84.0/255.0 alpha:1];
            imageViewGlude.translatesAutoresizingMaskIntoConstraints = NO;
            [self.navigationController.navigationBar addSubview:imageViewGlude];

            int glueXposition =34;
            if ([UIDevice currentDevice].userInterfaceIdiom == UIUserInterfaceIdiomPad)
            { glueXposition = 42;}
            
            NSLayoutConstraint *constraintLeading = [NSLayoutConstraint constraintWithItem:imageViewGlude attribute:NSLayoutAttributeLeading relatedBy:NSLayoutRelationEqual toItem:self.navigationController.navigationBar attribute:NSLayoutAttributeCenterX multiplier:1.0 constant:glueXposition];
            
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

    // Cells
    [self.collectionView registerNib:[UINib nibWithNibName:NSStringFromClass([CollectionViewCell class]) bundle:nil] forCellWithReuseIdentifier:NSStringFromClass([CollectionViewCell class])];
    
    [self.collectionView registerNib:[UINib nibWithNibName:NSStringFromClass([EmptyViewCell class]) bundle:nil] forCellWithReuseIdentifier:NSStringFromClass([EmptyViewCell class])];

    
    [self.collectionView registerNib:[UINib nibWithNibName:NSStringFromClass([PlanCollectionViewCell class]) bundle:nil] forCellWithReuseIdentifier:NSStringFromClass([PlanCollectionViewCell class])];
    
    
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

    
    //Just for the plan cell
    
    planArray = @[@{@"name":@"BASIC PLAN",
                    @"price_per_month": @"$10",
                    @"benefits":@[@"Tekst opisujacy korzysci",@"Tekst opisujacy korzysci",@"Tekst opisujacy korzysci"]
                    },
                  @{@"name":@"PRO PLAN",
                    @"price_per_month": @"$20",
                    @"benefits":@[@"Tekst opisujacy korzysci",@"Tekst opisujacy korzysci",@"Tekst opisujacy korzysci"]
                      },
                  @{@"name":@"STARTER PLAN",
                    @"price_per_month": @"Free",
                    @"benefits":@[@"Tekst opisujacy korzysci",@"Tekst opisujacy korzysci",@"Tekst opisujacy korzysci"]
                      }];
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
///end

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
    
    if (isPlanSelected == YES)
    {
         return MAX([planArray count], 1);
    }
    else
    {
        return MAX([[[ItemManager instance] currentItemList] count], 1);
    }
  //    return [[[ItemManager instance] currentItemList] count];
}

- (UIEdgeInsets) collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout insetForSectionAtIndex:(NSInteger)section
{
    
    if (isPlanSelected == NO)
    {
         return UIEdgeInsetsMake(5.0, 0.0, self.view.frame.size.height, 0.0);
    }
    else
    {
        return UIEdgeInsetsMake(5.0, 0.0, self.view.frame.size.height, 0.0);
    }
    
   
}

// The cell that is returned must be retrieved from a call to -dequeueReusableCellWithReuseIdentifier:forIndexPath:
- (UICollectionViewCell *) collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath
{
    if (isPlanSelected == NO)
    {
        if ([[[ItemManager instance] currentItemList] count]>0)
        {
            CollectionViewCell *cell = (CollectionViewCell *) [collectionView dequeueReusableCellWithReuseIdentifier:NSStringFromClass([CollectionViewCell class]) forIndexPath:indexPath];
            
            cell.item = [[ItemManager instance].currentItemList getItemAtIndex:indexPath.item];
            cell.delegate = self;
            cell.tag = indexPath.item;
            cell.buttonPlayVideo.tag = indexPath.item;
            cell.buttonArrow.tag = indexPath.item;
            cell.buttonAvatarName.tag = indexPath.item;
            cell.indexPath = indexPath;
            ItemColors *color=[Settings colorForServiceName:cell.item.service];
            cell.viewInternalContentView.backgroundColor = color.background;
            cell.colorView.backgroundColor = color.buttonNormal;
            
            cell.shareView.backgroundColor = color.buttonNormal;
            
            [cell.buttonGlueIt setBackgroundImage:[UIImage cl_imageWithColor:color.buttonNormal] forState:UIControlStateNormal];
            [cell.buttonGlueIt setBackgroundImage:[UIImage cl_imageWithColor:color.buttonActive] forState:UIControlStateSelected];
            
            if (isTeeth == YES)
            {
                [cell.buttonGlueIt setTitle:@"GLUE IT" forState:UIControlStateNormal];
                cell.unGlueButtonImage.hidden = YES;
                // Check here with your conditions...
                if (cell.item.isRead == YES || cell.item.hasPin == NO) {
                    if (indexPath.row <scrolledInt)
                    {
                        cell.blurImageView.image = nil;
                    }
                    else
                    {
                        cell.blurImageView.image = [UIImage imageNamed:@"read-pattern"];
                    }
                }
               
            }
            else if (isGlue == YES)
            {
                cell.unGlueButtonImage.hidden = NO;
                [cell.buttonGlueIt setTitle:@"UNGLUE" forState:UIControlStateNormal];
                [cell.unGlueButtonImage setTintColor:color.buttonNormal];
                
                cell.blurImageView.image =nil;
            }
            
            [cell.buttonLike setBackgroundImage:[UIImage cl_imageWithColor:color.buttonNormal] forState:UIControlStateNormal];
            [cell.buttonLike setBackgroundImage:[UIImage cl_imageWithColor:color.buttonActive] forState:UIControlStateSelected];
            
            
            [cell.buttonLink setBackgroundImage:[UIImage cl_imageWithColor:color.buttonNormal] forState:UIControlStateNormal];
            [cell.buttonLink setBackgroundImage:[UIImage cl_imageWithColor:color.buttonActive]
                                       forState:UIControlStateSelected];
            
            [cell.buttonComment setBackgroundImage:[UIImage cl_imageWithColor:color.buttonNormal] forState:UIControlStateNormal];
            [cell.buttonComment setBackgroundImage:[UIImage cl_imageWithColor:color.buttonActive] forState:UIControlStateSelected];
            
            
            [cell.buttonArrow setBackgroundImage:[UIImage cl_imageWithColor:color.buttonNormal] forState:UIControlStateNormal];
            [cell.buttonArrow setBackgroundImage:[UIImage cl_imageWithColor:color.buttonActive] forState:UIControlStateSelected];
            
            cell.bottomHideView.backgroundColor = color.background;
            //    cell.bottomView.backgroundColor = color.buttonActive;
            /// End color
            [cell expand:[[dictExpanded objectForKey:cell.item.itemId] boolValue]];
            return cell;
        }
        else
        {
            EmptyViewCell *cell =(EmptyViewCell *) [collectionView dequeueReusableCellWithReuseIdentifier:NSStringFromClass([EmptyViewCell class]) forIndexPath:indexPath];
            cell.delegate =self;
            cell.buttonAdd.tag = indexPath.item;
            return  cell;
        }
    }
    else
    {
        PlanCollectionViewCell *cell = (PlanCollectionViewCell *)[collectionView dequeueReusableCellWithReuseIdentifier:NSStringFromClass([PlanCollectionViewCell class]) forIndexPath:indexPath];
     
        NSDictionary *planDict = [planArray objectAtIndex:indexPath.row];
        cell.labelPlan.text =[planDict valueForKey:@"name"];
        cell.labelTime.text = @"/month";
        cell.labelPrice.text = [planDict valueForKey:@"price_per_month"];
        cell.tag = indexPath.row;

        NSArray *stringArray = [planDict valueForKey:@"benefits"];
//      
     
        NSTextAttachment *textAttachment = [[NSTextAttachment alloc] init];
        textAttachment.image = [UIImage imageNamed:@"CircleSmall.png"];
        
        NSAttributedString *attrStringWithImage = [NSAttributedString attributedStringWithAttachment:textAttachment];
       
        NSMutableString *benefittsString;
        NSMutableAttributedString *attributedString =[[NSMutableAttributedString alloc] initWithString:@" "];
        
        for (NSString *string in stringArray)
        {
             [attributedString appendAttributedString:attrStringWithImage];
            benefittsString = [NSMutableString stringWithFormat:@"   %@ \n ",string];
             
             NSMutableAttributedString *attributedStringTest =[[NSMutableAttributedString alloc] initWithString:benefittsString];
            [attributedString appendAttributedString:attributedStringTest];
        }
        
        
        cell.labelPlanDetail.font =[UIFont fontWithName:@"AvenirNext-Regular" size:16];
        cell.labelPlanDetail.attributedText = attributedString;
        cell.buttonChoose.tag = indexPath.row;
        return cell;
    }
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
    if (isPlanSelected == YES)
    {
        NSMutableString *stringMutable;
        NSDictionary *planDict = [planArray objectAtIndex:indexPath.row];
        NSArray *stringArray = [planDict valueForKey:@"benefits"];
        for (NSString *string in stringArray)
        {
            [stringMutable appendFormat:@"    %@ \n",string];
        }
        CGSize itemCellSize =CGSizeMake(self.view.frame.size.width, 210+35*[stringArray count]); //210 fix height and
         return itemCellSize;
    }

//    Item *item = [[ItemManager instance].currentItemList getItemAtIndex:indexPath.item];

    CGFloat cellWidth = self.view.frame.size.width - 20;
    
    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad)
    {
        cellWidth = self.view.frame.size.width - 40;
    }
    else
    {
        if (self.view.bounds.size.width > self.view.bounds.size.height)
        {
            cellWidth = self.view.frame.size.width - 40;
        }
        else
        {
            cellWidth = self.view.frame.size.width - 20;
        }
    }
//    BOOL isExapnded = [[dictExpanded objectForKey:item.itemId]boolValue];
    CGSize itemCellSize;
    if ([[[ItemManager instance] currentItemList] count]>0)
    {
//        itemCellSize =[CollectionViewCell cellSizeWithItem:item forCellWidth:cellWidth isExpanded:isExapnded];
        
            {
                
                {
                    Item *item = [[ItemManager instance].currentItemList getItemAtIndex:indexPath.item];
                    
                    CGFloat cellWidth = self.view.frame.size.width - 20;
                    
                    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad)
                    {
                        cellWidth = self.view.frame.size.width - 40;
                    }
                    else
                    {
                        if (self.view.bounds.size.width > self.view.bounds.size.height)
                        {
                            cellWidth = self.view.frame.size.width - 40;
                        }
                        else
                        {
                            cellWidth = self.view.frame.size.width - 20;
                        }
                    }
                    
                    BOOL isExpand = [[dictExpanded objectForKey:item.itemId]boolValue];
                    
                    // Getting ImageVeiw Height
                    CGFloat imageContentRatio;
                    
                    if ([item.media numberOfVideos] > 0)
                    {
                        Image *img = [item.media largeImage];
                        float imageHeight = [img.height floatValue];
                        float imageWidth = [img.width floatValue];
                        imageContentRatio = imageHeight/imageWidth;
                        
                    }else if ([item.media numberOfImages] > 0){
                        
                        Image *img = [item.media largeImage];
                        if (img.height == nil || img.width == nil)
                        {
                            imageContentRatio = 0;
                        }else
                        {
                            float imageHeight = [img.height floatValue];
                            float imageWidth = [img.width floatValue];
                            imageContentRatio = imageHeight/imageWidth;
                        }
                    }else{
                        
                        imageContentRatio = 0;
                    }
                    
                    {
                        /************************************/
                        CGFloat buttonGlueitTop = 15;       // Button Glueit Top Constraint
                        CGFloat buttonGlueitHeight = 40;    // Button Glueit Height Constraint
                        
                        /************************************/
                        CGFloat imageContentviewTop = 15;   // imageContentview Top Constraint
                        CGFloat imageHeight = imageContentRatio * cellWidth;
                        
                        /************************************/
                        CGFloat titlelabelTop = 0;          // Titlelabel Top Constraint
                        
                        // Title Height...
                        CGFloat titleHeight = 0;
                        
                        NSMutableAttributedString *titleAttrubutedString = nil;
                        
                        if (![item.title  isEqual:[NSNull null]])
                        {
                            UIFont *font = [UIFont fontWithName:@"AvenirNext-Bold" size:24];
                            
                            NSMutableParagraphStyle *paragraphStyle = [[NSMutableParagraphStyle alloc] init];
                            paragraphStyle.alignment = NSTextAlignmentLeft;
                            paragraphStyle.lineSpacing = 0;
                            paragraphStyle.minimumLineHeight = font.lineHeight;
                            paragraphStyle.maximumLineHeight = font.lineHeight;
                            paragraphStyle.lineHeightMultiple = 1;
                            paragraphStyle.firstLineHeadIndent = 0;
                            paragraphStyle.lineBreakMode = NSLineBreakByWordWrapping;
                            
                            titleAttrubutedString = [[NSMutableAttributedString alloc]initWithString:item.title attributes:@{NSFontAttributeName:font,NSParagraphStyleAttributeName:paragraphStyle,NSKernAttributeName:@(0)}];
                            
                            {
                                // For LabelTitle
                                NSMutableDictionary *linkattributedTitle = [NSMutableDictionary dictionary];
                                linkattributedTitle[(NSString *) kCTForegroundColorAttributeName] = [UIColor colorWithRed:0.0 green:(CGFloat) (122.0 / 255.0) blue:1.0 alpha:1];
                                linkattributedTitle[(NSString *) kCTUnderlineStyleAttributeName] = @YES;
                                linkattributedTitle[(NSString *) kCTFontAttributeName] = [UIFont boldSystemFontOfSize:15];
                                  
                                NSDataDetector *linkDetector = [NSDataDetector dataDetectorWithTypes:NSTextCheckingTypeLink error:nil];
                                NSArray *results = [linkDetector matchesInString:item.title options:0 range:NSMakeRange(0, [item.title length])];
                                
                                for (NSTextCheckingResult *result in results) {
                                    
                                    if ([result resultType] == NSTextCheckingTypeLink) {
                                        [titleAttrubutedString setAttributes:linkattributedTitle range:result.range];
                                    }
                                }
                                
                                NSRegularExpression *mentionExpression = [NSRegularExpression regularExpressionWithPattern:@"@(\\w+)|#(\\w+)" options:NO error:nil];
                                NSArray *matches = [mentionExpression matchesInString:item.title options:0 range:NSMakeRange(0, [item.title length])];
                                
                                for (NSTextCheckingResult *result in matches)
                                {
                                    NSArray *keys = @[(id) kCTForegroundColorAttributeName, (id) kCTUnderlineStyleAttributeName];
                                    NSArray *objects = @[[UIColor redColor], @(kCTUnderlineStyleNone)];
                                    
                                    NSDictionary *linkAttributes = @{keys : objects};
                                    
                                    [titleAttrubutedString setAttributes:linkAttributes range:result.range];
                                }
                            }
                            
                            
                            CGSize requiretitleHeight = [TTTAttributedLabel sizeThatFitsAttributedString:titleAttrubutedString withConstraints:CGSizeMake(cellWidth-20, CGFLOAT_MAX) limitedToNumberOfLines:0];
                            titleHeight = requiretitleHeight.height;
                            
                            if ([item.title length])
                            {
                                titlelabelTop = 5;
                            }
                        }
                        
                        /************************************/
                        CGFloat timeLabelTop = 5;           // TimeLabel Bottom Constraint
                        
                        NSString *timeString = [NSString stringWithFormat:@"POSTED %@ BY %@",[item.createdAt dateTimeAgo],[item author]];
                        
                        CGFloat timeHeight = [timeString boundingRectWithSize:CGSizeMake(cellWidth-20, CGFLOAT_MAX) options:0 attributes:@{NSFontAttributeName:[UIFont fontWithName:@"AvenirNext-Regular" size:12]} context:NULL].size.height;
                        
                        /************************************/
                        CGFloat descriptionLabelTop = 0;        // descriptionLabelTop Top  Constraint
                        
                        // Description height...
                        CGFloat descriptionHeight = 0;
                        
                        NSMutableAttributedString *descAttributedString = nil;
                        
                        if (![item.description isEqual:[NSNull null]])
                        {
                            UIFont *font = [UIFont fontWithName:@"AvenirNext-Regular" size:16];
                            
                            NSMutableParagraphStyle *paragraphStyle = [[NSMutableParagraphStyle alloc] init];
                            paragraphStyle.alignment = NSTextAlignmentLeft;
                            paragraphStyle.lineSpacing = 0;
                            paragraphStyle.minimumLineHeight = font.lineHeight;
                            paragraphStyle.maximumLineHeight = font.lineHeight;
                            paragraphStyle.lineHeightMultiple = 1;
                            paragraphStyle.firstLineHeadIndent = 0;
                            paragraphStyle.lineBreakMode = NSLineBreakByWordWrapping;
                            
                            descAttributedString = [[NSMutableAttributedString alloc]initWithString:item.description attributes:@{NSFontAttributeName:font,NSParagraphStyleAttributeName:paragraphStyle,NSKernAttributeName:@(0)}];
                            
                            CGSize requiredDescHeight = [TTTAttributedLabel sizeThatFitsAttributedString:descAttributedString withConstraints:CGSizeMake(cellWidth-20, CGFLOAT_MAX) limitedToNumberOfLines:0];
                            descriptionHeight = requiredDescHeight.height;
                            
                            {
                                // For Description link
                                NSMutableDictionary *linkattributedDesc = [NSMutableDictionary dictionary];
                                linkattributedDesc[(NSString *) kCTForegroundColorAttributeName] = [UIColor colorWithRed:0.0 green:(CGFloat) (122.0 / 255.0) blue:1.0 alpha:1];
                                linkattributedDesc[(NSString *) kCTUnderlineStyleAttributeName] = @YES;
                                linkattributedDesc[(NSString *) kCTFontAttributeName] = [UIFont boldSystemFontOfSize:12];
                                
                                NSDataDetector *linkDetector = [NSDataDetector dataDetectorWithTypes:NSTextCheckingTypeLink error:nil];
                                NSArray *results = [linkDetector matchesInString:item.description options:0 range:NSMakeRange(0, [item.description length])];
                                
                                for (NSTextCheckingResult *result in results) {
                                    
                                    if ([result resultType] == NSTextCheckingTypeLink) {
                                        [descAttributedString setAttributes:linkattributedDesc range:result.range];
                                    }
                                }
                            }
                            
                            if ([item.description length])
                            {
                                descriptionLabelTop = 5;
                            }
                        }
                        
                        /************************************/
                        CGFloat expandViewTop = 10;      // expandViewButton Top  Constraint
                        
                        CGFloat expandView = 0;
                        if (isExpand)
                        {
                            expandView = 80;
                        }
                        
                        CGFloat expandViewButtonHeight = 30;      // ExpandArrow Button Height Constraint
                        
                        CGFloat height = buttonGlueitTop+buttonGlueitHeight+imageContentviewTop+imageHeight+titlelabelTop+titleHeight+timeLabelTop+timeHeight+descriptionLabelTop+descriptionHeight+expandViewTop+expandView+expandViewButtonHeight;
                        
                        itemCellSize =  CGSizeMake(cellWidth, height);
                        
                        //        CGFloat differences = cell.viewInternalContentView.frame.size.height-height;
                        //
                        ////        if (differences > 1.0 || differences < -1.0)
                        //        {
                        //            CGFloat TitleLabelDifference = cell.labelTitle.frame.size.height - titleHeight;
                        ////            if (TitleLabelDifference > 1.0 || TitleLabelDifference < -1.0)
                        //            {
                        //                NSLog(@"Titlelabel: %@, Manual: %.1f, Difference: %.1f",NSStringFromCGRect(cell.labelTitle.frame),titleHeight,TitleLabelDifference);
                        ////
                        ////                NSLog(@"Title Attribute:%@",cell.labelTitle.attributedText);
                        ////                NSLog(@"Title Manual Attribute:%@",titleAttrubutedString);
                        //            }
                        //
                        //            CGFloat timeLabelDifference = cell.labelTime.frame.size.height - timeHeight;
                        ////            if (timeLabelDifference > 1.0 || timeLabelDifference < -1.0)
                        //            {
                        //                NSLog(@"Timelabel: %@, Manual: %.1f, Difference: %.1f",NSStringFromCGRect(cell.labelTime.frame),timeHeight,timeLabelDifference);
                        //
                        ////                NSLog(@"Timelabel Attribute:%@",cell.labelTime.text);
                        ////                NSLog(@"Timelabel Manual Attribute:%@",timeString);
                        //            }
                        //
                        //            CGFloat descriptionLabelDifference = cell.labelDescription.frame.size.height - descriptionHeight;
                        ////            if (descriptionLabelDifference > 1.0 || descriptionLabelDifference < -1.0)
                        //            {
                        //                NSLog(@"DescriptionLabel: %@, Manual: %.1f, Difference: %.1f",NSStringFromCGRect(cell.labelDescription.frame),descriptionHeight,descriptionLabelDifference);
                        //
                        ////                NSLog(@"DescriptionLabel Attribute:%@",cell.labelDescription.attributedText);
                        ////                NSLog(@"DescriptionLabel Manual Attribute:%@",descAttributedString);
                        //            }
                        //            
                        //            NSLog(@"Automatic: %@, Manual: %@, Difference: %.1f", NSStringFromCGSize(cell.viewInternalContentView.frame.size),NSStringFromCGSize(CGSizeMake(cellWidth, height)),differences);
                        //            NSLog(@"\n\n");
                        //        }
                    }
                    
                    //    return cell.viewInternalContentView.frame.size;
                }
                
            }
    }
    
    else
    {
        itemCellSize = CGSizeMake(cellWidth, 340);
    }
     return itemCellSize;
}

- (void) willRotateToInterfaceOrientation:(UIInterfaceOrientation)toInterfaceOrientation duration:(NSTimeInterval)duration
{
    //    [super willRotateToInterfaceOrientation:toInterfaceOrientation duration:duration];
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
//    [self setShowSearchBar];
//    searchBarNav.text = tagString;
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
#pragma mark - Set pre read
- (void)scrollViewDidEndDecelerating:(UIScrollView *)scrollView
{
    if (isTeeth == YES)
    {
        for (UICollectionViewCell *cell in [self.collectionView visibleCells])
        {
            NSIndexPath *indexPath = [self.collectionView indexPathForCell:cell];
            NSLog(@"%@",indexPath);
            
            NSLog(@"Section Number %ld", (long)indexPath.section);
            NSLog(@"Row Number %ld", (long)indexPath.row);
            
            if (scrolledInt <(int)indexPath.row)
            {
                scrolledInt = (int)indexPath.row;
            }
        }
        [self.collectionViewLayout invalidateLayout];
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

#pragma mark - Emptycell Actions

-(void)clickedAddSbusription:(EmptyViewCell *)cell
{
    DDLogInfo(@"SUBSCRIBE");
    
    UINavigationController *navController = (UINavigationController *) [self.storyboard instantiateViewControllerWithIdentifier:@"SubscribeViewController"];
    //    navController.modalTransitionStyle = UIModalTransitionStyleCrossDissolve;
    [self presentViewController:navController animated:YES completion:nil];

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
            [self.collectionView reloadData];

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
    else
    {
        [self.slidingViewController resetTopViewAnimated:YES];
    }
 }

#pragma mark DelegateMethod
-(void)clickedOnUpgrade
{
    if (self.slidingViewController.currentTopViewPosition == ECSlidingViewControllerTopViewPositionCentered)
    {
        [self.slidingViewController anchorTopViewToLeftAnimated:YES];
    }
    else
    {
        [self.slidingViewController resetTopViewAnimated:YES];
    }
    isPlanSelected = YES;
    [self.unreadButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    imageViewCrocodileTeeth.hidden = YES;
 
    [self.gluedButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    imageViewGlude.hidden = YES;
    
    self.unreadButton.userInteractionEnabled=YES;
    self.gluedButton.userInteractionEnabled=YES;
    [self.collectionView reloadData];
}


#pragma mark - Actions
- (IBAction)unReadButtonAction:(UIButton*)sender
{
    imageViewGlude.hidden = YES;
    imageViewCrocodileTeeth.hidden = NO;
    isPlanSelected = NO;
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
    [self.collectionView reloadData];

}
- (IBAction)gluedButtonAction:(UIButton*)sender
{
    imageViewGlude.hidden = NO;
    imageViewCrocodileTeeth.hidden = YES;
    isPlanSelected = NO;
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
    [self.collectionView reloadData];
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

-(void)collectionViewCell:(CollectionViewCell *)cell didExpand:(BOOL)expand
{
    [dictExpanded setObject:@(expand) forKey:cell.item.itemId];
  
    [self.collectionView performBatchUpdates:^{
        [self.collectionView.collectionViewLayout invalidateLayout];
    } completion:^(BOOL finished) {

    }];
    
    [UIView animateWithDuration:0.3 animations:^{
        [cell expand:expand];
        [cell.viewInternalContentView setNeedsLayout];
        [cell.viewInternalContentView layoutIfNeeded];
    }];
//    [self.collectionView reloadData];
//    [self.collectionView reloadItemsAtIndexPaths:@[cell.indexPath]];
}

@end
