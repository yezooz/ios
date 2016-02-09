//
//  CollectionViewCell.m
//  EpicGlue
//
//  Created by Infoenum02 on 07/07/15.
//  Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <CocoaLumberjack/DDLogMacros.h>
#import "CollectionViewCell.h"
#import "NSDate+TimeAgo.h"
#import "TTTAttributedLabel.h"
#import "MHFacebookImageViewer.h"
#import "UIImageView+MHFacebookImageViewer.h"
#import "UIImageView+UIActivityIndicatorForSDWebImage.h"
#import "UIImageView+XLProgressIndicator.h"
#import "Settings.h"
#import "Media.h"
#import "Image.h"
#import "ItemColors.h"
#import "ItemManager.h"


@interface CollectionViewCell () <TTTAttributedLabelDelegate, UIActionSheetDelegate, MHFacebookImageViewerDatasource, UIGestureRecognizerDelegate>
{
    NSURL *_url,*_inUrl;
    NSString *strtitle, *strServiceName, *strAvatarName;
}

@property(strong, nonatomic) IBOutlet UIImageView *imageAvatar;
@property(strong, nonatomic) IBOutlet UIView *viewImageContentView;
@property(strong, nonatomic) IBOutlet UILabel *labelUsername;
@property(strong, nonatomic) IBOutlet UIButton *buttonAuthorImage;
@property(strong, nonatomic) IBOutlet TTTAttributedLabel *labelUrl;
@property(strong, nonatomic) IBOutlet TTTAttributedLabel *labelDescription;
@property(strong, nonatomic) IBOutlet UILabel *labelDate;
@property(strong, nonatomic) IBOutlet TTTAttributedLabel *labelTitle;
@property(strong, nonatomic) IBOutlet UILabel *labelComment;
@property(strong, nonatomic) IBOutlet UILabel *labelLike;
@property(strong, nonatomic) IBOutlet UIButton *buttonRetry;


- (IBAction)videoPlaybutton:(UIButton *)sender;

@end

@implementation CollectionViewCell
{
    IBOutlet NSLayoutConstraint *constraintAspectRatio;
    NSLayoutConstraint *constraintImageContainerZeroHeight;
   
    IBOutlet NSLayoutConstraint *constraintHeightBottomView;
    NSLayoutConstraint *constraintHeightZero;
    
    NSString *strdescription;
    IBOutlet NSLayoutConstraint *constraintTitleTop;
    IBOutlet NSLayoutConstraint *constraintDescriptionTop;
    
}

- (void) awakeFromNib
{
    [super awakeFromNib];
//    [self hiddenViews:YES];
//    self.viewHeightConstraint.constant = 0;
    [self.dict setObject:[NSNumber numberWithBool:NO] forKey:@"BottomView"];

    
    
    constraintImageContainerZeroHeight = [NSLayoutConstraint constraintWithItem:self.viewImageContentView attribute:NSLayoutAttributeHeight relatedBy:NSLayoutRelationEqual toItem:nil attribute:NSLayoutAttributeNotAnAttribute multiplier:1.0 constant:0];
    {
        self.viewHeightConstraint = [NSLayoutConstraint constraintWithItem:self.bottomHideView attribute:NSLayoutAttributeHeight relatedBy:NSLayoutRelationEqual toItem:nil attribute:NSLayoutAttributeNotAnAttribute multiplier:1.0 constant:0];
        self.linkView.hidden=YES;
        self.likeView.hidden=YES;
        self.commentView.hidden=YES;
        [self.bottomHideView removeConstraint:self.viewHeightConstraint];
        [self.bottomHideView addConstraint:self.viewHeightConstraint];
    }
    
    CALayer *layer = [self.viewInternalContentView layer];
//    layer.shadowColor = [[UIColor blackColor] CGColor];
//    layer.shadowOffset = CGSizeMake(0, 10);
//    layer.shadowOpacity = 1.0;
//    layer.masksToBounds = NO;
    //    layer.shouldRasterize = YES;
//    layer.shadowRadius = 2.0f;

    [layer setCornerRadius:20.0f];

//    [layer setBorderWidth:1.0f];

    //    self.buttonAuthorImage.clipsToBounds = YES;
    //    self.buttonAuthorImage.layer.cornerRadius = self.buttonAuthorImage.frame.size.width / 2;

    self.imageAvatar.clipsToBounds = YES;
    self.imageAvatar.layer.cornerRadius = self.imageAvatar.frame.size.width / 2;

    // For LabeDescription
    NSMutableDictionary *linkattributedDesc = [NSMutableDictionary dictionary];
    linkattributedDesc[(NSString *) kCTForegroundColorAttributeName] = [UIColor colorWithRed:0.0 green:(CGFloat) (122.0 / 255.0) blue:1.0 alpha:1];
    linkattributedDesc[(NSString *) kCTUnderlineStyleAttributeName] = @YES;
    linkattributedDesc[(NSString *) kCTFontAttributeName] = [UIFont boldSystemFontOfSize:12];

    self.labelDescription.enabledTextCheckingTypes = NSTextCheckingTypeLink;
    self.labelDescription.delegate = self;
    self.labelDescription.linkAttributes = linkattributedDesc;

    // For LabelTitle
    NSMutableDictionary *linkattributedTitle = [NSMutableDictionary dictionary];
    linkattributedTitle[(NSString *) kCTForegroundColorAttributeName] = [UIColor colorWithRed:0.0 green:(CGFloat) (122.0 / 255.0) blue:1.0 alpha:1];
    linkattributedTitle[(NSString *) kCTUnderlineStyleAttributeName] = @YES;
    linkattributedTitle[(NSString *) kCTFontAttributeName] = [UIFont boldSystemFontOfSize:15];

    self.labelTitle.linkAttributes = linkattributedTitle;
    self.labelTitle.enabledTextCheckingTypes = NSTextCheckingTypeLink;
    self.labelTitle.delegate = self;

    // For LabelUrl

    // For LabelTitle
    NSMutableDictionary *linkattributedUrl = [NSMutableDictionary dictionary];
    linkattributedUrl[(NSString *) kCTForegroundColorAttributeName] = [UIColor colorWithRed:0.0 green:(CGFloat) (122.0 / 255.0) blue:1.0 alpha:1];
    linkattributedUrl[(NSString *) kCTUnderlineStyleAttributeName] = @YES;
    linkattributedUrl[(NSString *) kCTFontAttributeName] = [UIFont boldSystemFontOfSize:15];

    self.labelUrl.linkAttributes = linkattributedUrl;
    self.labelUrl.enabledTextCheckingTypes = NSTextCheckingTypeLink;
    self.labelUrl.delegate = self;
    
    
    //New Code
    {
        self.linkView.layer.masksToBounds=YES;
        self.linkView.layer.cornerRadius=self.linkView.frame.size.height/2;
        self.likeView.layer.masksToBounds=YES;
        self.likeView.layer.cornerRadius=self.linkView.frame.size.height/2;
        self.commentView.layer.masksToBounds=YES;
        self.commentView.layer.cornerRadius=self.linkView.frame.size.height/2;
        self.likeImageView.tintColor=[UIColor whiteColor];
        self.colorView.layer.cornerRadius=self.colorView.frame.size.height/2;
        self.buttonGlueIt.layer.cornerRadius=self.buttonGlueIt.frame.size.height/2;
        
        
       //Rounded Bottom corners
//        CAShapeLayer * maskLayer = [CAShapeLayer layer];
//        maskLayer.path = [UIBezierPath bezierPathWithRoundedRect: self.bottomView.bounds byRoundingCorners: UIRectCornerBottomLeft | UIRectCornerBottomRight cornerRadii: (CGSize){20.0f, 20.0f}].CGPath;
//        self.bottomView.layer.mask = maskLayer;
    
        
    }

}

- (void) setItem:(Item *)item
{
//    DDLogInfo(@"setItem:%@", item.itemId);
    _item = item;
    [self.labelComment setText:[NSString stringWithFormat:@"(%d)", [item.comments intValue]]];
    [self.labelLike setText:[NSString stringWithFormat:@"(%d)", [item.points intValue]]];

    if (![item.title isEqual:[NSNull null]])
    {
        [self.labelTitle setText:item.title];
    } else
    {
        [self.labelTitle setText:@""];
    }

    if (![item.description isEqual:[NSNull null]])
    {
        [self.labelDescription setText:item.description];
    } else
    {
        [self.labelDescription setText:@""];
    }

    [self.buttonAvatarName setTitle:item.author forState:UIControlStateNormal];
//    [self.labelUrl setText:item.url];
    strtitle = item.title;
    _url = [NSURL URLWithString:item.url];
    _inUrl=[NSURL URLWithString:item.urlIn];
    
    //Added Code
    {
//        [self.labelTime setText:[item.createdAt dateTimeAgo]];
        self.labelTime.text=[NSString stringWithFormat:@"POSTED %@ BY %@",[item.createdAt dateTimeAgo],@"ADAM"];
  
    }
    
    strAvatarName = item.author;
    strServiceName = item.service;

    if (![item.title isEqual:[NSNull null]])
    {
        NSString *strTitle = item.title;
        NSError *error = nil;

        NSRegularExpression *mentionExpression = [NSRegularExpression regularExpressionWithPattern:@"@(\\w+)|#(\\w+)" options:NO error:&error];
        NSArray *matches = [mentionExpression matchesInString:strTitle options:0 range:NSMakeRange(0, [strTitle length])];

        for (NSTextCheckingResult *match in matches)
        {
            NSArray *keys = @[(id) kCTForegroundColorAttributeName, (id) kCTUnderlineStyleAttributeName];
            NSArray *objects = @[[UIColor redColor], @(kCTUnderlineStyleNone)];
            NSDictionary *linkAttributes = @{keys : objects};
            [self.labelTitle addLinkWithTextCheckingResult:match attributes:linkAttributes];
        }
    }

    // Author Image
    if ([item.authorMedia numberOfImages] == 0)
    {
        [self.imageAvatar setImage:[UIImage imageNamed:@"AuthorImage"]];
    } else
    {
        Image *img = [item.authorMedia largeImage];
        NSURL *urlImage = [NSURL URLWithString:img.URL];

        [self.imageAvatar setImageWithURL:urlImage completed:^(UIImage *image, NSError *error, SDImageCacheType cacheType, NSURL *imageURL)
        {
        }     usingActivityIndicatorStyle:UIActivityIndicatorViewStyleGray];
    }

    //    [self.buttonServiceImage setImage:[UIImage imageNamed:item.service] forState:UIControlStateNormal];

//    self.viewInternalContentView.layer.shadowColor = [[Settings colorForServiceName:item.service].buttonNormal CGColor];
//
//    if (item.isRead)
//    {
//        self.viewInternalContentView.backgroundColor = [UIColor grayColor];
//    } else
//    {
//        self.viewInternalContentView.backgroundColor = [UIColor whiteColor];
//    }

    __weak typeof(self) weakSelf = self;

    // for Image URL and Video URL
    if ([item.media numberOfVideos] > 0)
    {
        Image *img = [item.media largeImage];
        NSURL *urlImage = [NSURL URLWithString:img.URL];

        // XlImageView
//        [self.imageView setImageWithProgressIndicatorAndURL:urlImage];

        self.buttonRetry.hidden = YES;
        [self.imageView setImageWithProgressIndicatorAndURL:urlImage success:^(UIImage *image)
        {

//            NSLog(@"Success:%@",urlImage);
            weakSelf.buttonPlayVideo.hidden = NO;


        }                                           failure:^(NSError *error)
        {

            NSLog(@"Fail: %@\nError: %@", urlImage, error);

            weakSelf.buttonRetry.hidden = NO;
            weakSelf.buttonPlayVideo.hidden = YES;

        }];

        [self.viewImageContentView removeConstraint:constraintAspectRatio];
        [self.imageView setUserInteractionEnabled:NO];

        float imageHeight = [img.height floatValue];
        float imageWidth = [img.width floatValue];
        constraintAspectRatio = [NSLayoutConstraint constraintWithItem:self.viewImageContentView
                                                             attribute:NSLayoutAttributeHeight
                                                             relatedBy:NSLayoutRelationEqual
                                                                toItem:self.viewImageContentView
                                                             attribute:NSLayoutAttributeWidth
                                                            multiplier:imageHeight / imageWidth
                                                              constant:0];

        [self.viewImageContentView removeConstraint:constraintImageContainerZeroHeight];
        [self.viewImageContentView addConstraint:constraintAspectRatio];
    } else if ([item.media numberOfImages] > 0)
    {
        Image *img = [item.media largeImage];

        if (img.height == nil || img.width == nil)
        {
            self.imageView.image = nil;
            [self.viewImageContentView removeConstraint:constraintAspectRatio];
            [self.viewImageContentView addConstraint:constraintImageContainerZeroHeight];
            self.buttonPlayVideo.hidden = YES;
        } else
        {
            NSURL *urlImage = [NSURL URLWithString:img.URL];

//            [self.imageView setImageWithProgressIndicatorAndURL:urlImage];

            self.buttonRetry.hidden = YES;
            [self.imageView setImageWithProgressIndicatorAndURL:urlImage success:^(UIImage *image)
            {

            }                                           failure:^(NSError *error)
            {
                weakSelf.buttonRetry.hidden = NO;

                NSLog(@"Fail: %@\nError: %@", urlImage, error);
            }];


            [self.imageView setUserInteractionEnabled:YES];

            // MHFaceBook ImageView
            [self.imageView setupImageViewer];
            [self.imageView setupImageViewerWithCompletionOnOpen:^
            {
            }                                            onClose:^
            {
            }];

            [self.viewImageContentView removeConstraint:constraintAspectRatio];

            float imageHeight = [img.height floatValue];
            float imageWidth = [img.width floatValue];
            constraintAspectRatio = [NSLayoutConstraint constraintWithItem:self.viewImageContentView
                                                                 attribute:NSLayoutAttributeHeight
                                                                 relatedBy:NSLayoutRelationEqual
                                                                    toItem:self.viewImageContentView
                                                                 attribute:NSLayoutAttributeWidth
                                                                multiplier:imageHeight / imageWidth
                                                                  constant:0];

            [self.viewImageContentView removeConstraint:constraintImageContainerZeroHeight];
            [self.viewImageContentView addConstraint:constraintAspectRatio];
        }

        self.buttonPlayVideo.hidden = YES;
    }
    else
    {
        self.imageView.image = nil;
        [self.viewImageContentView removeConstraint:constraintAspectRatio];
        [self.viewImageContentView addConstraint:constraintImageContainerZeroHeight];
        self.buttonRetry.hidden = YES;
        self.buttonPlayVideo.hidden = YES;
    }

    constraintTitleTop.constant = ([self.labelTitle.text length]) ? 5 : 0;
    constraintDescriptionTop.constant = ([self.labelDescription.text length]) ? 5 : 0;
}

#pragma mark - Actions Buttons

- (IBAction)retryAction:(UIButton *)sender
{
    __weak typeof(self) weakSelf = self;

    // for Image URL and Video URL
    if ([_item.media numberOfVideos] > 0)
    {
        Image *img = [_item.media largeImage];
        NSURL *urlImage = [NSURL URLWithString:img.URL];

        self.buttonRetry.hidden = YES;
        [self.imageView setImageWithProgressIndicatorAndURL:urlImage success:^(UIImage *image)
        {
            weakSelf.buttonRetry.hidden = YES;
            weakSelf.buttonPlayVideo.hidden = NO;
        }                                           failure:^(NSError *error)
        {
            weakSelf.buttonRetry.hidden = NO;
            weakSelf.buttonPlayVideo.hidden = YES;
        }];

    } else if ([_item.media numberOfImages] > 0)
    {
        Image *img = [_item.media largeImage];

        NSURL *urlImage = [NSURL URLWithString:img.URL];

        self.buttonRetry.hidden = YES;
        [self.imageView setImageWithProgressIndicatorAndURL:urlImage success:^(UIImage *image)
        {
            weakSelf.buttonRetry.hidden = YES;
        }                                           failure:^(NSError *error)
        {
            weakSelf.buttonRetry.hidden = NO;
        }];
    }
    else
    {
        self.buttonRetry.hidden = YES;
    }
}

- (IBAction)videoPlaybutton:(UIButton *)sender
{
    if (self.delegate != nil && [self.delegate respondsToSelector:@selector(clickedVideoPlay:item:)])
    {
        [self.delegate clickedVideoPlay:self item:self.item];
    }
}

#pragma mark - TTTextAttributedLabelText Delegate Method

- (void)attributedLabel:(TTTAttributedLabel *)label didSelectLinkWithTextCheckingResult:(NSTextCheckingResult *)result
{
    NSRange range = [result rangeAtIndex:0];
    if (self.delegate != nil && [self.delegate respondsToSelector:@selector(clickedHashtagAndMention:)])
    {
        [self.delegate clickedHashtagAndMention:[strtitle substringWithRange:range]];
    }
}

- (void) actionSheet:(UIActionSheet *)actionSheet clickedButtonAtIndex:(NSInteger)buttonIndex
{
    if (buttonIndex != [actionSheet cancelButtonIndex])
    {
        [[UIApplication sharedApplication] openURL:_url];
    }
}
- (IBAction)buttonGlueIt:(id)sender
{
    [self.delegate gluedCodeButtonAction:self];
}

- (IBAction)buttonLinkAction:(id)sender
{
    
    if (self.delegate != nil && [self.delegate respondsToSelector:@selector(clickedURLLink:title:)])
    {
        [self.delegate clickedURLLink:_url title:strtitle];
    }
}
- (IBAction)buttonLikeAction:(id)sender
{
    if (self.delegate != nil && [self.delegate respondsToSelector:@selector(actionForShareButton:)])
    {
       [self.delegate actionForShareButton:self];
    }
    

}
- (IBAction)buttonCommentAction:(id)sender
{
    if (self.delegate != nil && [self.delegate respondsToSelector:@selector(clickedURLLink:title:)])
    {
        [self.delegate clickedURLLink:_inUrl title:strtitle];
    }

}
- (IBAction)buttonBottomAction:(id)sender
{
   
//     [self hiddenViews:NO];
    

    BOOL isSelected = [self.dict objectForKey:@"BottomView"];
    if (isSelected == NO) {

        self.viewHeightConstraint = [NSLayoutConstraint constraintWithItem:self.bottomHideView
                                                                 attribute:NSLayoutAttributeHeight
                                                                 relatedBy:NSLayoutRelationEqual
                                                                    toItem:self.bottomHideView
                                                                 attribute:NSLayoutAttributeWidth
                                                                multiplier:80
                                                                  constant:0];
        
        [self.bottomHideView removeConstraint:self.viewHeightConstraint];
        [self.bottomHideView addConstraint:self.viewHeightConstraint];
        [self.dict setObject:[NSNumber numberWithBool:YES] forKey:@"BottomView"];
    }
    else
    {
        self.viewHeightConstraint = [NSLayoutConstraint constraintWithItem:self.bottomHideView
                                                                 attribute:NSLayoutAttributeHeight
                                                                 relatedBy:NSLayoutRelationEqual
                                                                    toItem:self.bottomHideView
                                                                 attribute:NSLayoutAttributeWidth
                                                                multiplier:0
                                                                  constant:0];
        
        [self.bottomHideView removeConstraint:self.viewHeightConstraint];
        [self.bottomHideView addConstraint:self.viewHeightConstraint];
        [self.dict setObject:[NSNumber numberWithBool:NO] forKey:@"BottomView"];
    }
    
    [self.delegate viewHeightDetail:self ];
     NSLog(@"Single tap action3");
}


- (IBAction)btnarrowDown:(UIButton *)sender
{
//    if (self.delegate != nil && [self.delegate respondsToSelector:@selector(clickedArrowDown:)])
//    {
//        [self.delegate clickedArrowDown:self];
//    }
}

- (IBAction)buttonAvatarName:(UIButton *)sender
{
    NSString *avatarNameStr = [NSString stringWithFormat:@"@%@", strAvatarName];
    if (self.delegate != nil && [self.delegate respondsToSelector:@selector(clickAuthor:)])
    {
        [self.delegate clickAuthor:avatarNameStr];
    }
}

- (IBAction)buttonServiceName:(UIButton *)sender
{
    if (self.delegate != nil && [self.delegate respondsToSelector:@selector(clickedServiceName:)])
    {
        [self.delegate clickedServiceName:strServiceName];
    }
}

- (NSInteger) numberImagesForImageViewer:(MHFacebookImageViewer *)imageViewer
{
    return 0;
}

- (NSURL *) imageURLAtIndex:(NSInteger)index imageViewer:(MHFacebookImageViewer *)imageViewer
{
    return nil;
}

- (UIImage *) imageDefaultAtIndex:(NSInteger)index imageViewer:(MHFacebookImageViewer *)imageViewer
{
    return nil;
}

#pragma mark viewHeid

-(void)hiddenViews:(BOOL)isHidden
{
    self.linkView.hidden=isHidden;
    self.likeView.hidden=isHidden;
    self.commentView.hidden=isHidden;
    self.bottomHideView.hidden = isHidden;
}




@end
