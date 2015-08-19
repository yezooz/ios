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

- (void)clickedVideoPlay:(CollectionViewCell *)cell item:(Item *)item;

- (void)clickedURLLink:(NSURL *)url title:(NSString *)title;

- (void)clickedArrowDown:(CollectionViewCell *)cell url:(NSURL *)urlcell;

- (void)clickedHashtagAndMention:(NSString *)tagString;

- (void)clickAuthor:(NSString *)name;

- (void)clickedServiceName:(NSString *)service;

@end

@interface CollectionViewCell : UICollectionViewCell

@property(strong, nonatomic) IBOutlet UIView *viewInternalContentView;
@property(strong, nonatomic) IBOutlet UIButton *buttonPlayVideo;
@property(strong, nonatomic) IBOutlet UIButton *buttonArrow;

@property(strong, nonatomic) IBOutlet UIButton *buttonAvatarName;
@property(strong, nonatomic) IBOutlet UIButton *buttonServiceImage;
@property(strong, nonatomic) IBOutlet UIImageView *imageView;

@property(nonatomic, strong) Item *item;

@property(unsafe_unretained) id <CollectionViewCellDelegate> delegate;

@end