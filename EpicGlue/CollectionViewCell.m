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


@property(strong, nonatomic) IBOutlet UILabel *labelComment;
@property(strong, nonatomic) IBOutlet UILabel *labelLike;
@property(strong, nonatomic) IBOutlet UIButton *buttonRetry;

@end

@implementation CollectionViewCell
{
    IBOutlet NSLayoutConstraint *constraintAspectRatio;
    NSLayoutConstraint *constraintImageContainerZeroHeight;
   
    IBOutlet NSLayoutConstraint *constraintHeightBottomView;
    
    IBOutlet NSLayoutConstraint *constraintTitleTop;
    IBOutlet NSLayoutConstraint *constraintDescriptionTop;
}

- (void) awakeFromNib
{
    [super awakeFromNib];
    
    constraintImageContainerZeroHeight = [NSLayoutConstraint constraintWithItem:self.viewImageContentView attribute:NSLayoutAttributeHeight relatedBy:NSLayoutRelationEqual toItem:nil attribute:NSLayoutAttributeNotAnAttribute multiplier:1.0 constant:0];
    
    self.viewInternalContentView.layer.cornerRadius = 10.0;

    // For LabeDescription
    NSMutableDictionary *linkattributedDesc = [NSMutableDictionary dictionary];
    linkattributedDesc[(NSString *) kCTForegroundColorAttributeName] = [UIColor colorWithRed:0.0 green:(CGFloat) (122.0 / 255.0) blue:1.0 alpha:1];
    linkattributedDesc[(NSString *) kCTUnderlineStyleAttributeName] = @YES;
    linkattributedDesc[(NSString *) kCTFontAttributeName] = [UIFont boldSystemFontOfSize:12];

    self.labelDescription.enabledTextCheckingTypes = NSTextCheckingTypeLink;
    self.labelDescription.delegate = self;
    if (self.item != nil)
        
    {
        
        self.labelDescription.linkAttributes = [[self class]linkArttributtedDescription:self.item];
        
    }

    // For LabelTitle
    NSMutableDictionary *linkattributedTitle = [NSMutableDictionary dictionary];
    linkattributedTitle[(NSString *) kCTForegroundColorAttributeName] = [UIColor colorWithRed:0.0 green:(CGFloat) (122.0 / 255.0) blue:1.0 alpha:1];
    linkattributedTitle[(NSString *) kCTUnderlineStyleAttributeName] = @YES;
    linkattributedTitle[(NSString *) kCTFontAttributeName] = [UIFont boldSystemFontOfSize:15];

    self.labelTitle.linkAttributes = [[self class] linkAttributedTitle];
    self.labelTitle.enabledTextCheckingTypes = NSTextCheckingTypeLink;
    self.labelTitle.delegate = self;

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
        self.buttonGlueIt.layer.masksToBounds = YES;

        self.buttonComment.layer.cornerRadius = self.buttonComment.frame.size.height/2;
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
    self.labelTime.text=[NSString stringWithFormat:@"POSTED %@ BY %@",[item.createdAt dateTimeAgo],[item author]];

    if (![item.title isEqual:[NSNull null]])
    {
        NSError *error = nil;

        NSRegularExpression *mentionExpression = [NSRegularExpression regularExpressionWithPattern:@"@(\\w+)|#(\\w+)" options:NO error:&error];
        NSArray *matches = [mentionExpression matchesInString:item.title options:0 range:NSMakeRange(0, [item.title length])];

        for (NSTextCheckingResult *match in matches)
        {
            NSArray *keys = @[(id) kCTForegroundColorAttributeName, (id) kCTUnderlineStyleAttributeName];
            NSArray *objects = @[[UIColor redColor], @(kCTUnderlineStyleNone)];
            NSDictionary *linkAttributes = @{keys : objects};
            [self.labelTitle addLinkWithTextCheckingResult:match attributes:linkAttributes];
        }
    }

    //    [self.buttonServiceImage setImage:[UIImage imageNamed:item.service] forState:UIControlStateNormal];

//    self.viewInternalContentView.layer.shadowColor = [[Settings colorForServiceName:item.service].buttonNormal CGColor];
//     ItemColors *colors=[Settings colorForServiceName:item.service];
//    self.viewInternalContentView.backgroundColor = colors.background;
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
    
    
    self.labelDescription.linkAttributes = [[self class]linkArttributtedDescription:self.item];
    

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
        [self.delegate clickedHashtagAndMention:[self.item.title substringWithRange:range]];
    }
}

- (void) attributedLabel:(TTTAttributedLabel *)label didSelectLinkWithURL:(NSURL *)url
{
    // by me
    if (self.delegate != nil && [self.delegate respondsToSelector:@selector(clickedURLLink:title:)])
    {
        //        NSURL *url = [NSURL URLWithString:self.item.url];
        [self.delegate clickedURLLink:url title:self.item.title];
    }
}


- (void) actionSheet:(UIActionSheet *)actionSheet clickedButtonAtIndex:(NSInteger)buttonIndex
{
    if (buttonIndex != [actionSheet cancelButtonIndex])
    {
        NSURL *url = [NSURL URLWithString:self.item.url];
        [[UIApplication sharedApplication] openURL:url];
    }
}

#pragma Buttons Action

- (IBAction)buttonGlueIt:(id)sender
{
    [self.delegate gluedCodeButtonAction:self];
}


- (IBAction)buttonShareAction:(id)sender
{
    if (self.delegate != nil && [self.delegate respondsToSelector:@selector(clickedURLLink:title:)])
    {
        NSURL *url = [NSURL URLWithString:self.item.url];
        [self.delegate clickedURLLink:url title:self.item.title];
    }
}


- (IBAction)buttonLinkAction:(id)sender
{
    if (self.delegate != nil && [self.delegate respondsToSelector:@selector(clickedURLLink:title:)])
    {
        NSURL *url = [NSURL URLWithString:self.item.url];

        [self.delegate clickedURLLink:url title:self.item.title];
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
        NSURL *inUrl=[NSURL URLWithString:self.item.urlIn];

        [self.delegate clickedURLLink:inUrl title:self.item.title];
    }
}

-(void)expand:(BOOL)shouldExpand
{
    if (shouldExpand)
    {
        constraintHeightBottomView.constant = 80;
        [self.buttonArrow setImage:[UIImage imageNamed:@"upArrow"] forState:UIControlStateNormal];
    }
    else
    {
        constraintHeightBottomView.constant = 0;
        [self.buttonArrow setImage:[UIImage imageNamed:@"downArrow"] forState:UIControlStateNormal];
    }
}

- (IBAction)buttonBottomAction:(id)sender
{
    BOOL isExpand;
    
    if (constraintHeightBottomView.constant == 0)
    {
        isExpand = YES;
    }
    else
    {
        isExpand = NO;
    }
    
    if ([self.delegate respondsToSelector:@selector(collectionViewCell:didExpand:)])
    {
        [self.delegate collectionViewCell:self didExpand:isExpand];
    }
}



- (IBAction)buttonAvatarName:(UIButton *)sender
{
    //    NSString *avatarNameStr = [NSString stringWithFormat:@"@%@", self.item.author];
    //    if (self.delegate != nil && [self.delegate respondsToSelector:@selector(clickAuthor:)])
    //    {
    //        [self.delegate clickAuthor:avatarNameStr];
    //    }
}

- (IBAction)buttonServiceName:(UIButton *)sender
{
    if (self.delegate != nil && [self.delegate respondsToSelector:@selector(clickedServiceName:)])
    {
        [self.delegate clickedServiceName:self.item.service];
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

#pragma mark - Class Method Starts

+(UIFont *)AlvirNextBold_24
{
    return [UIFont fontWithName:@"AvenirNext-Bold" size:24];
}
+(UIFont *)AlvirNext_Regular_16
{
    return [UIFont fontWithName:@"AvenirNext-Regular" size:16];
}

+(UIFont *)AlvirNext_Regular_12
{
    return [UIFont fontWithName:@"AvenirNext-Regular" size:12];
}

+(NSMutableParagraphStyle *)pragraphStyleFormat:(UIFont *)font
{
    static NSMutableParagraphStyle *paragraphStyle = nil;
    if (!paragraphStyle)
    {
        paragraphStyle = [[NSMutableParagraphStyle alloc] init];
        paragraphStyle.alignment = NSTextAlignmentLeft;
        paragraphStyle.lineSpacing = 0;
        paragraphStyle.minimumLineHeight = font.lineHeight;
        paragraphStyle.maximumLineHeight = font.lineHeight;
        paragraphStyle.lineHeightMultiple = 1;
        paragraphStyle.firstLineHeadIndent = 0;
        paragraphStyle.lineBreakMode = NSLineBreakByWordWrapping;
    }
    return paragraphStyle;
}

+(CGFloat)imageContentRatio:(Item *)item
{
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
    
    return imageContentRatio;
}


//Time String

+(NSString *)timeString:(Item *)item
{
    return  [NSString stringWithFormat:@"POSTED %@ BY %@",[item.createdAt dateTimeAgo],[item author]];
}

+(NSMutableDictionary *)linkAttributedTitle
{
    NSMutableDictionary *linkattributedTitle = [NSMutableDictionary dictionary];
    linkattributedTitle[(NSString *) kCTForegroundColorAttributeName] = [UIColor colorWithRed:0.0 green:(CGFloat) (122.0 / 255.0) blue:1.0 alpha:1];
    linkattributedTitle[(NSString *) kCTUnderlineStyleAttributeName] = @YES;
    linkattributedTitle[(NSString *) kCTFontAttributeName] = [UIFont boldSystemFontOfSize:15];

    return linkattributedTitle;
}
// Title String
+(CGFloat)titleHeight:(NSMutableAttributedString *)titleAttrubutedString item:(Item *)item cellWidth:(CGFloat)width
{
    // For LabelTitle
    NSMutableAttributedString *attibutedString = titleAttrubutedString;
    NSDataDetector *linkDetector = [NSDataDetector dataDetectorWithTypes:NSTextCheckingTypeLink error:nil];
    NSArray *results = [linkDetector matchesInString:item.title options:0 range:NSMakeRange(0, [item.title length])];
    
    for (NSTextCheckingResult *result in results) {
        
        if ([result resultType] == NSTextCheckingTypeLink) {
            [attibutedString setAttributes:[self linkAttributedTitle] range:result.range];
        }
    }
    
    NSRegularExpression *mentionExpression = [NSRegularExpression regularExpressionWithPattern:@"@(\\w+)|#(\\w+)" options:NO error:nil];
    NSArray *matches = [mentionExpression matchesInString:item.title options:0 range:NSMakeRange(0, [item.title length])];
    
    for (NSTextCheckingResult *result in matches)
    {
        NSArray *keys = @[(id) kCTForegroundColorAttributeName, (id) kCTUnderlineStyleAttributeName];
        NSArray *objects = @[[UIColor redColor], @(kCTUnderlineStyleNone)];
        
        NSDictionary *linkAttributes = @{keys : objects};
       [attibutedString setAttributes:linkAttributes range:result.range];
    }
    
    CGSize requiretitleHeight = [TTTAttributedLabel sizeThatFitsAttributedString:titleAttrubutedString withConstraints:CGSizeMake(width-20, CGFLOAT_MAX) limitedToNumberOfLines:0];
    
    return requiretitleHeight.height;
}

+(NSMutableDictionary *)linkArttributtedDescription:(Item *)item
{
    NSMutableDictionary *linkattributedDesc = [NSMutableDictionary dictionary];
    //    ItemColors *colors=[Settings colorForServiceName:item.service];
    //    linkattributedDesc[(NSString *) kCTForegroundColorAttributeName] =colors.buttonNormal;
    //    [UIColor colorWithRed:0.0 green:(CGFloat) (122.0 / 255.0) blue:1.0 alpha:1];
    linkattributedDesc[(NSString *) kCTForegroundColorAttributeName] = [UIColor blackColor];
    linkattributedDesc[(NSString *) kCTUnderlineStyleAttributeName] = @YES;
    linkattributedDesc[(NSString *) kCTFontAttributeName] = [UIFont fontWithName:@"AvenirNext-DemiBold" size:12];
    return linkattributedDesc;
}

+(CGFloat)descriptionHeight:(NSMutableAttributedString *)descriptionAttributedString item:(Item *)item cellWidth:(CGFloat)width
{
        {
            // For Description link
            NSDataDetector *linkDetector = [NSDataDetector dataDetectorWithTypes:NSTextCheckingTypeLink error:nil];
            NSArray *results = [linkDetector matchesInString:item.description options:0 range:NSMakeRange(0, [item.description length])];
            
            for (NSTextCheckingResult *result in results) {
                
                if ([result resultType] == NSTextCheckingTypeLink) {
                    [descriptionAttributedString setAttributes:[self linkArttributtedDescription:item] range:result.range];
                }
            }
        }
    CGSize requiredDescHeight = [TTTAttributedLabel sizeThatFitsAttributedString:descriptionAttributedString withConstraints:CGSizeMake(width-20, CGFLOAT_MAX) limitedToNumberOfLines:0];
    return  requiredDescHeight.height;
}

+(CGSize)cellSizeWithItem:(Item*)item forCellWidth:(CGFloat)cellWidth isExpanded:(BOOL)isExpanded
{
    // Getting ImageVeiw Height
    CGFloat imageContentRatio = [self imageContentRatio:item];
    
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
        UIFont *font = [self AlvirNextBold_24];
        NSMutableParagraphStyle *paragraphStyle = [self pragraphStyleFormat:font];
        
        titleAttrubutedString = [[NSMutableAttributedString alloc]initWithString:item.title attributes:@{NSFontAttributeName:font,NSParagraphStyleAttributeName:paragraphStyle,NSKernAttributeName:@(0)}];
        titleHeight = [self titleHeight:titleAttrubutedString item:item cellWidth:cellWidth];
        
        if ([item.title length])
        {
            titlelabelTop = 5;
        }
    }
    /************************************/
    CGFloat timeLabelTop = 5;           // TimeLabel Bottom Constraint
    
    NSString *timeString = [self timeString:item];
    
    CGFloat timeHeight = [timeString boundingRectWithSize:CGSizeMake(cellWidth-20, CGFLOAT_MAX) options:0 attributes:@{NSFontAttributeName:[self AlvirNext_Regular_12]} context:NULL].size.height;
    
    /************************************/
    CGFloat descriptionLabelTop = 0;        // descriptionLabelTop Top  Constraint
    
    // Description height...
    CGFloat descriptionHeight = 0;
    
    NSMutableAttributedString *descAttributedString = nil;
    
    if (![item.description isEqual:[NSNull null]])
    {
        UIFont *font = [self AlvirNext_Regular_16];
        NSMutableParagraphStyle *paragraphStyle = [self pragraphStyleFormat:font];
        
        descAttributedString = [[NSMutableAttributedString alloc]initWithString:item.description attributes:@{NSFontAttributeName:font,NSParagraphStyleAttributeName:paragraphStyle,NSKernAttributeName:@(0)}];
        descriptionHeight = [self descriptionHeight:descAttributedString item:item cellWidth:cellWidth];
        
        if ([item.description length])
        {
            descriptionLabelTop = 5;
        }
    }
    
    /************************************/
    CGFloat expandViewTop = 10;      // expandViewButton Top  Constraint
    
    CGFloat expandView = 0;
    if (isExpanded)
    {
        expandView = 80;
    }
    
    CGFloat expandViewButtonHeight = 30;      // ExpandArrow Button Height Constraint
    
    CGFloat height = buttonGlueitTop+buttonGlueitHeight+imageContentviewTop+imageHeight+titlelabelTop+titleHeight+timeLabelTop+timeHeight+descriptionLabelTop+descriptionHeight+expandViewTop+expandView+expandViewButtonHeight;
    
    return CGSizeMake(cellWidth, height);
}
#pragma mark - FIXME
    //    static CollectionViewCell *cell = nil;
    //
    //    if (cell == nil)
    //    {
    //        cell = [[[NSBundle mainBundle] loadNibNamed:NSStringFromClass([CollectionViewCell class]) owner:nil options:nil] firstObject];
    //    }
    //
    //    CGRect rect = cell.frame;
    //    rect.size.width = cellWidth;
    //    cell.frame = rect;
    //
    //    cell.item = item;
    //    [cell expand:[[dictExpanded objectForKey:cell.item.itemId] boolValue]];
    //
    //    [cell.viewInternalContentView setNeedsLayout];
    //    [cell setNeedsLayout];
    //    [cell layoutIfNeeded];
    //-----------------------------------//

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
    //    }
    
    //    return cell.viewInternalContentView.frame.size;


@end
