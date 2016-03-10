//
//  EmptyViewCell.h
//  EpicGlue
//
//  Created by Infoenum02 on 28/02/16.
//  Copyright © 2016 Only Epic Apps. All rights reserved.
//

#import <UIKit/UIKit.h>

@class EmptyViewCell;

@protocol EmptyCellDelegate <NSObject>

- (void)clickedAddSbusription:(EmptyViewCell *)cell;

@end

@interface EmptyViewCell : UICollectionViewCell

@property(strong, nonatomic) IBOutlet UIButton *buttonAdd;
@property(unsafe_unretained) id <EmptyCellDelegate> delegate;
@end
