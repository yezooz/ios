//
//  CollectionViewCell.h
//  EpicGlue
//
//  Created by Infoenum02 on 07/07/15.
//  Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "Item.h"

@class CollectionViewCell;

@protocol CollectionViewCellDelegate <NSObject>

- (void) clickedVideoPlay:(CollectionViewCell *)cell item:(Item *)item;

- (void) clickedURLLink:(NSURL *)url title:(NSString *)title;

- (void) clickedArrowDown:(CollectionViewCell *)cell;

- (void) clickedHashtagAndMention:(NSString *)tagString;

- (void) clickAuthor:(NSString *)name;

- (void) clickedServiceName:(NSString *)service;

<<<<<<< HEAD
- (void) clickedAtBottomMenu:(CollectionViewCell *)cell isOpen:(BOOL)isOpen;

-(void) actionForShareButton:(CollectionViewCell *)cell;
=======
- (void)  gluedCodeButtonAction:(CollectionViewCell *)cell;
>>>>>>> 18bdb5566ef48dd445a24bd99c6cbed88916a852

@end

@interface CollectionViewCell : UICollectionViewCell

@property(strong, nonatomic) IBOutlet UIView *viewInternalContentView;
@property(strong, nonatomic) IBOutlet UIButton *buttonPlayVideo;
@property(strong, nonatomic) IBOutlet UIButton *buttonArrow;

@property(strong, nonatomic) IBOutlet UIButton *buttonAvatarName;
@property(strong, nonatomic) IBOutlet UIButton *buttonServiceImage;
@property(strong, nonatomic) IBOutlet UIImageView *imageView;
@property (strong, nonatomic) IBOutlet UIView *linkView;
@property (strong, nonatomic) IBOutlet UIView *likeView;
@property (strong, nonatomic) IBOutlet UIView *commentView;

@property(nonatomic, strong) Item *item;
@property (strong, nonatomic) IBOutlet UIImageView *likeImageView;
@property (strong, nonatomic) IBOutlet UIView *colorView;
@property (strong, nonatomic) IBOutlet UIButton *buttonGlueIt;
@property (strong, nonatomic) IBOutlet UILabel *labelTime;
@property (strong, nonatomic) IBOutlet UIView *bottomView;
@property (strong, nonatomic) IBOutlet UIView *bottomHideView;


@property(unsafe_unretained) id <CollectionViewCellDelegate> delegate;

@end