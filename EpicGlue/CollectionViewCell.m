//
//  CollectionViewCell.m
//  EpicGlue
//
//  Created by Infoenum02 on 07/07/15.
//  Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "CollectionViewCell.h"
#import "UIImageView+AFNetworking.h"
#import "NSDate+TimeAgo.h"
#import "TTTAttributedLabel.h"
#import "MHFacebookImageViewer.h"
#import "UIImageView+MHFacebookImageViewer.h"
#import "UIButton+AFNetworking.h"
#import "UIImageView+UIActivityIndicatorForSDWebImage.h"
#import "UIImageView+XLNetworking.h"
#import "UIImageView+XLProgressIndicator.h"
#import "XLCircleProgressIndicator.h"

@interface CollectionViewCell () <TTTAttributedLabelDelegate, UIActionSheetDelegate,MHFacebookImageViewerDatasource,UIGestureRecognizerDelegate> {
    NSURL *_url;
    int countNumber;
    NSString *strtitle, *strServiceName, *strAvatarName;

}
@property (strong, nonatomic) IBOutlet UIImageView *imageAvatar;


@property(strong, nonatomic) IBOutlet UIView *viewImageContentView;
@property(strong, nonatomic) IBOutlet UILabel *labelUsername;
@property(strong, nonatomic) IBOutlet UIButton *buttonAuthorImage;
@property (strong, nonatomic) IBOutlet TTTAttributedLabel *labelUrl;
@property(strong, nonatomic) IBOutlet TTTAttributedLabel *labelDescription;
@property(strong, nonatomic) IBOutlet UILabel *labelDate;
@property(strong, nonatomic) IBOutlet TTTAttributedLabel *labelTitle;
@property(strong, nonatomic) IBOutlet UILabel *labelLikeCount;
@property(strong, nonatomic) IBOutlet UILabel *labelCommentCount;

- (IBAction)videoPlaybutton:(UIButton *)sender;

@end

@implementation CollectionViewCell {
    IBOutlet NSLayoutConstraint *constraintAspectRatio;
    NSLayoutConstraint *constraintImageContainerZeroHeight;
    
    
    NSString *strdescription;
    IBOutlet NSLayoutConstraint *constraintTitleTop;
    IBOutlet NSLayoutConstraint *constraintDescriptionTop;
}

- (void)awakeFromNib {
    [super awakeFromNib];
    
    
    constraintImageContainerZeroHeight = [NSLayoutConstraint constraintWithItem:self.viewImageContentView attribute:NSLayoutAttributeHeight relatedBy:NSLayoutRelationEqual toItem:nil attribute:NSLayoutAttributeNotAnAttribute multiplier:1.0 constant:0];
    
    self.viewInternalContentView.layer.shadowOffset = CGSizeMake(0, 1);
    self.viewInternalContentView.layer.shadowOpacity = 0.4;
    self.viewInternalContentView.layer.shadowRadius = 2;
    self.viewInternalContentView.layer.shadowColor = [[UIColor blackColor] CGColor];
    //
    //    self.buttonAuthorImage.clipsToBounds = YES;
    //    self.buttonAuthorImage.layer.cornerRadius = self.buttonAuthorImage.frame.size.width / 2;
    
    self.imageAvatar.clipsToBounds = YES;
    self.imageAvatar.layer.cornerRadius = self.imageAvatar.frame.size.width / 2;
    
    self.viewImageContentView.layer.shadowOffset = CGSizeMake(0, 0.75);
    self.viewImageContentView.layer.shadowOpacity = 0.5;
    self.viewImageContentView.layer.shadowRadius = 1.5;
    self.viewImageContentView.layer.shadowColor = [[UIColor blackColor] CGColor];
    
    // For LabeDescription
    NSMutableDictionary *linkattributedDesc = [NSMutableDictionary dictionary];
    [linkattributedDesc setObject:[UIColor colorWithRed:0.0 green:122.0 / 255.0 blue:1.0 alpha:1] forKey:(NSString *) kCTForegroundColorAttributeName];
    [linkattributedDesc setObject:[NSNumber numberWithBool:YES] forKey:(NSString *) kCTUnderlineStyleAttributeName];
    [linkattributedDesc setObject:[UIFont boldSystemFontOfSize:12] forKey:(NSString *) kCTFontAttributeName];
    
    self.labelDescription.enabledTextCheckingTypes = NSTextCheckingTypeLink;
    self.labelDescription.delegate = self;
    self.labelDescription.linkAttributes = linkattributedDesc;
    
    // For LabelTitle
    NSMutableDictionary *linkattributedTitle = [NSMutableDictionary dictionary];
    [linkattributedTitle setObject:[UIColor colorWithRed:0.0 green:122.0 / 255.0 blue:1.0 alpha:1] forKey:(NSString *) kCTForegroundColorAttributeName];
    [linkattributedTitle setObject:[NSNumber numberWithBool:YES] forKey:(NSString *) kCTUnderlineStyleAttributeName];
    [linkattributedTitle setObject:[UIFont boldSystemFontOfSize:15] forKey:(NSString *) kCTFontAttributeName];
    
    self.labelTitle.linkAttributes = linkattributedTitle;
    self.labelTitle.enabledTextCheckingTypes = NSTextCheckingTypeLink;
    self.labelTitle.delegate = self;
    
    // For LabelUrl

    // For LabelTitle
    NSMutableDictionary *linkattributedUrl = [NSMutableDictionary dictionary];
    [linkattributedUrl setObject:[UIColor colorWithRed:0.0 green:122.0 / 255.0 blue:1.0 alpha:1] forKey:(NSString *) kCTForegroundColorAttributeName];
    [linkattributedUrl setObject:[NSNumber numberWithBool:YES] forKey:(NSString *) kCTUnderlineStyleAttributeName];
    [linkattributedUrl setObject:[UIFont boldSystemFontOfSize:15] forKey:(NSString *) kCTFontAttributeName];
    
    self.labelUrl.linkAttributes = linkattributedUrl;
    self.labelUrl.enabledTextCheckingTypes = NSTextCheckingTypeLink;
    self.labelUrl.delegate = self;

}

- (void)setItem:(Item *)item
{
    _item = item;
    
//    NSLog(@"Item URL- %@",item.url);
    [self.buttonAvatarName setTitle:item.author forState:UIControlStateNormal];
    [self.labelDescription setText:item.description];
    [self.labelTitle setText:item.title];
    [self.labelUrl setText:item.url];
    strtitle= item.title;
    _url = [NSURL URLWithString:item.url];
   // [self.labelLikeCount setText:[NSString stringWithFormat:@"%ld", (long) item.points]];
   //[self.labelCommentCount setText:[NSString stringWithFormat:@"%ld", (long) item.comments]];
    [self.labelDate setText:[item.createdAt dateTimeAgo]];
    strAvatarName = item.author;
    strServiceName = item.service;
    
    NSString *strTitle = item.title;
    NSLog(@"Description- %@ ",strdescription);
    NSError *error = nil;
   
    NSRegularExpression *mentionExpression = [NSRegularExpression regularExpressionWithPattern:@"@(\\w+)|#(\\w+)" options:NO error:&error];
    NSArray *matches = [mentionExpression matchesInString:strTitle options:0 range:NSMakeRange(0,[strTitle length])];
    NSLog(@"ARRAY- %@",matches);
    
    for (NSTextCheckingResult *match in matches)
    {
        NSArray *keys = [[NSArray alloc] initWithObjects:(id)kCTForegroundColorAttributeName, (id)kCTUnderlineStyleAttributeName, nil];
        NSArray *objects = [[NSArray alloc] initWithObjects:[UIColor redColor],[NSNumber numberWithInt:kCTUnderlineStyleNone], nil];
        NSDictionary *linkAttributes = [[NSDictionary alloc] initWithObjects:objects forKeys:keys];
        [self.labelTitle addLinkWithTextCheckingResult:match attributes:linkAttributes];
    }
    
    // Author Image
    if (item.authorImage == nil)
    {
        [self.imageAvatar setImage:[UIImage imageNamed:@"AuthorImage"] ];
    }
    else
    {
        NSURL *urlImage = [NSURL URLWithString:item.authorImage];
        
        [self.imageAvatar setImageWithURL:urlImage completed:^(UIImage *image, NSError *error, SDImageCacheType cacheType, NSURL *imageURL) {
            NSLog(@"Image ACTIVITY");
        } usingActivityIndicatorStyle:UIActivityIndicatorViewStyleGray];
    }
    
    // For service icon
    if ([item.service isEqualToString:@"instagram"])
    {
        [self.buttonServiceImage setImage:[UIImage imageNamed:@"InstagramImages"] forState:UIControlStateNormal];
    }
    else if ([item.service isEqualToString:@"twitter"])
    {
        [self.buttonServiceImage setImage:[UIImage imageNamed:@"twitterImage"] forState:UIControlStateNormal];
    }
    else if ([item.service isEqualToString:@"kickstarter"])
    {
        [self.buttonServiceImage setImage:[UIImage imageNamed:@"kickstarter.jpeg"] forState:UIControlStateNormal];
    }
    else if ([item.service isEqualToString:@"hacker_news"])
    {
        [self.buttonServiceImage setImage:[UIImage imageNamed:@"hacker_news"] forState:UIControlStateNormal];
    }
//    product_hunt
    else if ([item.service isEqualToString:@"product_hunt"])
    {
        
    [self.buttonServiceImage setImage:[UIImage imageNamed:@"product_hunt"] forState:UIControlStateNormal];
    }
    
    // for Imageurl and Videourl
    if ([item.mediaType isEqualToString:@"video"])
    {
        NSURL *urlImage = [NSURL URLWithString:item.imageLarge];
        
        // XlImageView
        [self.imageView setImageWithProgressIndicatorAndURL:urlImage];
        [self.viewImageContentView removeConstraint:constraintAspectRatio];
        [self.imageView setUserInteractionEnabled:NO];
        
        float imageHeight = item.imageLargeHeight;
        float imageWidth = item.imageLargeWidth;
        constraintAspectRatio = [NSLayoutConstraint constraintWithItem:self.viewImageContentView
                                                             attribute:NSLayoutAttributeHeight
                                                             relatedBy:NSLayoutRelationEqual
                                                                toItem:self.viewImageContentView
                                                             attribute:NSLayoutAttributeWidth
                                                            multiplier:imageHeight/imageWidth
                                                              constant:0];
        
        [self.viewImageContentView removeConstraint:constraintImageContainerZeroHeight];
        [self.viewImageContentView addConstraint:constraintAspectRatio];
        self.buttonPlayVideo.hidden = NO;
    }
    else if (item.imageLarge != nil) {
        NSURL *urlImage = [NSURL URLWithString:item.imageLarge];
        //        [self.imageView setImageWithURL:urlImage];
        [self.imageView setImageWithProgressIndicatorAndURL:urlImage];
        [self.imageView setUserInteractionEnabled:YES];
        
        // MHFaceBook ImageView
        [self.imageView setupImageViewer];
        [self.imageView setupImageViewerWithCompletionOnOpen:^{
            NSLog(@"OPEN");
            
        } onClose:^{
            NSLog(@"Close");
        }];
        
        [self.viewImageContentView removeConstraint:constraintAspectRatio];
        
        float imageHeight = item.imageLargeHeight;
        float imageWidth = item.imageLargeWidth;
        constraintAspectRatio = [NSLayoutConstraint constraintWithItem:self.viewImageContentView
                                                             attribute:NSLayoutAttributeHeight
                                                             relatedBy:NSLayoutRelationEqual
                                                                toItem:self.viewImageContentView
                                                             attribute:NSLayoutAttributeWidth
                                                            multiplier:imageHeight/imageWidth
                                                              constant:0];
        
        [self.viewImageContentView removeConstraint:constraintImageContainerZeroHeight];
        [self.viewImageContentView addConstraint:constraintAspectRatio];
        self.buttonPlayVideo.hidden = YES;
    }
    else {
        self.imageView.image = nil;
        [self.viewImageContentView removeConstraint:constraintAspectRatio];
        [self.viewImageContentView addConstraint:constraintImageContainerZeroHeight];
        self.buttonPlayVideo.hidden = YES;
    }
    
    constraintTitleTop.constant = ([self.labelTitle.text length]) ? 5 : 0;
    constraintDescriptionTop.constant = ([self.labelDescription.text length]) ? 5 : 0;
    
}

#pragma mark - Actions Buttons

- (IBAction)videoPlaybutton:(UIButton *)sender {
    if (self.delegate != nil && [self.delegate respondsToSelector:@selector(clickedVideoPlay:item:)]) {
        [self.delegate clickedVideoPlay:self item:self.item];
    }
}

#pragma mark - TTTextAttributedLabelText Delegate Method

- (void)attributedLabel:(TTTAttributedLabel *)label didSelectLinkWithURL:(NSURL *)url {
    _url = url;
    if (self.delegate != nil && [self.delegate respondsToSelector:@selector(clickedURLLink:title:)]) {
        [self.delegate clickedURLLink:url title:strtitle];
    }
}


- (void)attributedLabel:(TTTAttributedLabel *)label
didSelectLinkWithTextCheckingResult:(NSTextCheckingResult *)result
{
    NSRange range  = [result rangeAtIndex:0];
    NSLog(@"hashtag - %@",[strtitle substringWithRange:range]);
    if (self.delegate != nil &&[self.delegate respondsToSelector:@selector(clickedHashtagandMention:)])
    {
        [self.delegate clickedHashtagandMention:[strtitle substringWithRange:range]];
    }
}

- (void)actionSheet:(UIActionSheet *)actionSheet clickedButtonAtIndex:(NSInteger)buttonIndex {
    if (buttonIndex != [actionSheet cancelButtonIndex]) {
        [[UIApplication sharedApplication] openURL:_url];
    }
}

- (IBAction)btnarrowDown:(UIButton *)sender
{
    if (self.delegate != Nil && [self.delegate respondsToSelector:@selector(clickedArrowDown:url:)])
    {
        [self.delegate clickedArrowDown:self url:_url];
    }
}
- (IBAction)buttonAvatarName:(UIButton *)sender
{
    NSString *avatarNamestr = [NSString stringWithFormat:@"@%@",strAvatarName];
    if (self.delegate !=nil &&[self.delegate respondsToSelector:@selector(clickAvatarname:)])
    {
        [self.delegate clickAvatarname:avatarNamestr];
    }
}
- (IBAction)buttonServiceName:(UIButton *)sender
{
    if (self.delegate !=nil &&[self.delegate respondsToSelector:@selector(clickedServiceName:)])
    {
        [self.delegate clickedServiceName:strServiceName];
    }
}



@end
