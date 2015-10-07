//
//  FeedbackViewController.m
//  EpicGlue
//
//  Created by Infoenum02 on 07/10/15.
//  Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "FeedbackViewController.h"

static NSString * const kTextViewKey = @"Write here.";
@interface FeedbackViewController ()<UITextViewDelegate>
{

    IBOutlet UIView *borderView;
    IBOutlet UITextView *textViewFeedback;
    IBOutlet UIButton *buttonSubmit;
}
@end

@implementation FeedbackViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    
    // BorderView Layer
    borderView.layer.cornerRadius = 5;
    borderView.layer.masksToBounds = YES;
    borderView.layer.borderWidth  = 2;
    borderView.layer.borderColor = [UIColor darkGrayColor].CGColor;

    // TextView layer
    textViewFeedback.layer.cornerRadius = 5;
    textViewFeedback.layer.masksToBounds = YES;
    textViewFeedback.layer.borderWidth  = 2;
    textViewFeedback.layer.borderColor = [UIColor darkGrayColor].CGColor;
   [textViewFeedback becomeFirstResponder];
    if ([textViewFeedback.text isEqualToString:@""])
    {
        buttonSubmit.enabled = NO;
    }else
    {
        buttonSubmit.enabled = YES;
    }
    
    // Button layer

    [buttonSubmit.layer setShadowOffset:CGSizeMake(5, 5)];
    [buttonSubmit.layer setShadowOpacity:0.5];
    [buttonSubmit.layer setShadowColor:[UIColor blackColor].CGColor];
}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

/*
#pragma mark - Navigation

// In a storyboard-based application, you will often want to do a little preparation before navigation
- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender {
    // Get the new view controller using [segue destinationViewController].
    // Pass the selected object to the new view controller.
}
*/

#pragma mark - Button Actions

- (IBAction)buttonSubmit:(UIButton *)sender
{
    [textViewFeedback resignFirstResponder];
    [self dismissViewControllerAnimated:YES completion:nil];
    
}
- (IBAction)buttondismiss:(UIButton *)sender
{
    [textViewFeedback resignFirstResponder];
    [self dismissViewControllerAnimated:YES completion:nil];
}
#pragma mark -  TextView Delegate method

- (void)textViewDidBeginEditing:(UITextView *)textView
{
    if ([textViewFeedback.text isEqualToString:@""])
    {
        buttonSubmit.enabled = NO;
    }else
    {
        buttonSubmit.enabled = YES;
    }
    
}
- (void)textViewDidEndEditing:(UITextView *)textView
{
    if ([textViewFeedback.text isEqualToString:@""])
    {
        buttonSubmit.enabled = NO;
        
    }else
    {
        buttonSubmit.enabled = YES;
    }
    [textView resignFirstResponder];

}

- (BOOL)textView:(UITextView *)textView shouldChangeTextInRange:(NSRange)range replacementText:(NSString *)text
{
    if ([text isEqualToString:@"\n"])
    {
        [textView resignFirstResponder];
    }
    return YES;
}
@end
