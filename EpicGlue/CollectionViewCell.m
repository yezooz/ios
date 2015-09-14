//
//  CollectionViewCell.m
//  EpicGlue
//
//  Created by Infoenum02 on 07/07/15.
//  Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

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

@interface CollectionViewCell () <TTTAttributedLabelDelegate, UIActionSheetDelegate, MHFacebookImageViewerDatasource, UIGestureRecognizerDelegate> {
    NSURL *_url;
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

    CALayer *layer = [self.viewInternalContentView layer];
    layer.shadowColor = [[UIColor blackColor] CGColor];
    layer.shadowOffset = CGSizeMake(0, 10);
    layer.shadowOpacity = 1.0;
    layer.masksToBounds = NO;
//    layer.shouldRasterize = YES;
    layer.shadowRadius = 2.0f;

    [layer setCornerRadius:10.0f];

    [layer setBorderWidth:1.0f];

    //    self.buttonAuthorImage.clipsToBounds = YES;
    //    self.buttonAuthorImage.layer.cornerRadius = self.buttonAuthorImage.frame.size.width / 2;

    self.imageAvatar.clipsToBounds = YES;
    self.imageAvatar.layer.cornerRadius = self.imageAvatar.frame.size.width / 2;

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

- (void)setItem:(Item *)item {
    _item = item;

    if (![item.title isEqual:[NSNull null]]) {
        [self.labelTitle setText:item.title];
    } else {
        [self.labelTitle setText:@""];
    }

    if (![item.description isEqual:[NSNull null]]) {
        [self.labelDescription setText:item.description];
    } else {
        [self.labelDescription setText:@""];
    }
    
    [self.buttonAvatarName setTitle:item.author forState:UIControlStateNormal];
    [self.labelUrl setText:item.url];
    strtitle = item.title;
    _url = [NSURL URLWithString:item.url];
    
    [self.labelDate setText:[item.createdAt dateTimeAgo]];
    strAvatarName = item.author;
    strServiceName = item.service;

    if (![item.title isEqual:[NSNull null]]) {
        NSString *strTitle = item.title;
        NSError *error = nil;

        NSRegularExpression *mentionExpression = [NSRegularExpression regularExpressionWithPattern:@"@(\\w+)|#(\\w+)" options:NO error:&error];
        NSArray *matches = [mentionExpression matchesInString:strTitle options:0 range:NSMakeRange(0, [strTitle length])];

        for (NSTextCheckingResult *match in matches) {
            NSArray *keys = [[NSArray alloc] initWithObjects:(id) kCTForegroundColorAttributeName, (id) kCTUnderlineStyleAttributeName, nil];
            NSArray *objects = [[NSArray alloc] initWithObjects:[UIColor redColor], [NSNumber numberWithInt:kCTUnderlineStyleNone], nil];
            NSDictionary *linkAttributes = [[NSDictionary alloc] initWithObjects:objects forKeys:keys];
            [self.labelTitle addLinkWithTextCheckingResult:match attributes:linkAttributes];
        }
    }

    // Author Image
    if ([item.authorMedia numberOfImages] == 0) {
        [self.imageAvatar setImage:[UIImage imageNamed:@"AuthorImage"]];
    } else {
        Image *img = [item.authorMedia largeImage];
        NSURL *urlImage = [NSURL URLWithString:img.URL];

        [self.imageAvatar setImageWithURL:urlImage completed:^(UIImage *image, NSError *error, SDImageCacheType cacheType, NSURL *imageURL) {
        }     usingActivityIndicatorStyle:UIActivityIndicatorViewStyleGray];
    }

//    [self.buttonServiceImage setTitle:item.service forState:UIControlStateNormal];
    [self.buttonServiceImage setImage:[UIImage imageNamed:item.service] forState:UIControlStateNormal];

    self.viewInternalContentView.layer.shadowColor = [[Settings colorForServiceName:item.service] CGColor];
    self.viewInternalContentView.layer.borderColor = [[Settings colorForServiceName:item.service] CGColor];

    // for Image URL and Video URL
    if ([item.media numberOfVideos] > 0) {
        Image *img = [item.media largeImage];
        NSURL *urlImage = [NSURL URLWithString:img.URL];

        // XlImageView
        [self.imageView setImageWithProgressIndicatorAndURL:urlImage];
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
        self.buttonPlayVideo.hidden = NO;
    } else if ([item.media numberOfImages] > 0) {
        Image *img = [item.media largeImage];

        if (img.height == nil || img.width == nil) {
            self.imageView.image = nil;
            [self.viewImageContentView removeConstraint:constraintAspectRatio];
            [self.viewImageContentView addConstraint:constraintImageContainerZeroHeight];
            self.buttonPlayVideo.hidden = YES;
        } else {
            NSURL *urlImage = [NSURL URLWithString:img.URL];

            [self.imageView setImageWithProgressIndicatorAndURL:urlImage];
            [self.imageView setUserInteractionEnabled:YES];

            // MHFaceBook ImageView
            [self.imageView setupImageViewer];
            [self.imageView setupImageViewerWithCompletionOnOpen:^{} onClose:^{}];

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

- (void)            attributedLabel:(TTTAttributedLabel *)label
didSelectLinkWithTextCheckingResult:(NSTextCheckingResult *)result {
    NSRange range = [result rangeAtIndex:0];
    if (self.delegate != nil && [self.delegate respondsToSelector:@selector(clickedHashtagAndMention:)]) {
        [self.delegate clickedHashtagAndMention:[strtitle substringWithRange:range]];
    }
}

- (void)actionSheet:(UIActionSheet *)actionSheet clickedButtonAtIndex:(NSInteger)buttonIndex {
    if (buttonIndex != [actionSheet cancelButtonIndex]) {
        [[UIApplication sharedApplication] openURL:_url];
    }
}

- (IBAction)btnarrowDown:(UIButton *)sender {
    if (self.delegate != Nil && [self.delegate respondsToSelector:@selector(clickedArrowDown:url:)]) {
        [self.delegate clickedArrowDown:self url:_url];
    }
}

- (IBAction)buttonAvatarName:(UIButton *)sender {
    NSString *avatarNameStr = [NSString stringWithFormat:@"@%@", strAvatarName];
    if (self.delegate != nil && [self.delegate respondsToSelector:@selector(clickAuthor:)]) {
        [self.delegate clickAuthor:avatarNameStr];
    }
}

- (IBAction)buttonServiceName:(UIButton *)sender {
    if (self.delegate != nil && [self.delegate respondsToSelector:@selector(clickedServiceName:)]) {
        [self.delegate clickedServiceName:strServiceName];
    }
}


@end
