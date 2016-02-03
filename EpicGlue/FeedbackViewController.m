//
//  FeedbackViewController.m
//  EpicGlue
//
//  Created by Infoenum02 on 07/10/15.
//  Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "FeedbackViewController.h"

static NSString *const kTextViewKey = @"Write here.";

@interface FeedbackViewController () <UITextViewDelegate>
{

    IBOutlet UIBarButtonItem *submitButton;
    IBOutlet UIBarButtonItem *backButton;
    IBOutlet NSLayoutConstraint *bottomConstraint;
    IBOutlet UIView *borderView;
    IBOutlet UITextView *textViewFeedback;
//    IBOutlet UIButton *buttonSubmit;
}
@end

@implementation FeedbackViewController

- (void) viewDidLoad
{
    [super viewDidLoad];

    self.navigationController.navigationBar.titleTextAttributes = [NSDictionary dictionaryWithObject:[UIColor whiteColor] forKey:NSForegroundColorAttributeName];
    
    
    
    self.navigationItem.titleView.tintColor = [UIColor whiteColor];
    
    // Do any additional setup after loading the view.

    // BorderView Layer
//    borderView.layer.cornerRadius = 5;
//    borderView.layer.masksToBounds = YES;
//    borderView.layer.borderWidth = 2;
//    borderView.layer.borderColor = [UIColor darkGrayColor].CGColor;

    // TextView layer
    textViewFeedback.layer.cornerRadius = 15;
    textViewFeedback.layer.masksToBounds = YES;
//    textViewFeedback.layer.borderWidth = 2;
//    textViewFeedback.layer.borderColor = [UIColor darkGrayColor].CGColor;
    [textViewFeedback becomeFirstResponder];
    if ([textViewFeedback.text isEqualToString:@""])
    {
//        buttonSubmit.enabled = NO;
        submitButton.enabled = NO;
        
        
    } else
    {
//        buttonSubmit.enabled = YES;
        submitButton.enabled = YES;
    }

    // Button layer

//    [buttonSubmit.layer setShadowOffset:CGSizeMake(5, 5)];
//    [buttonSubmit.layer setShadowOpacity:0.5];
//    [buttonSubmit.layer setShadowColor:[UIColor blackColor].CGColor];
    
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(keyboardWillShow:)
                                                 name:UIKeyboardWillShowNotification
                                               object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(keyboardDidHide:)
                                                 name:UIKeyboardWillHideNotification
                                               object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(keyboardWillShow:)
                                                 name:UIKeyboardWillChangeFrameNotification
                                               object:nil];  // end //

    
}

- (void) didReceiveMemoryWarning
{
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

//- (IBAction)buttonSubmit:(UIButton *)sender
//{
//    [textViewFeedback resignFirstResponder];
//    [self dismissViewControllerAnimated:YES completion:nil];
//}

- (IBAction)buttonSubmitFeedBack:(id)sender
{
    [textViewFeedback resignFirstResponder];
    [self dismissViewControllerAnimated:YES completion:nil];
}

//- (IBAction)buttondismiss:(UIButton *)sender
//{
//    [textViewFeedback resignFirstResponder];
//    [self dismissViewControllerAnimated:YES completion:nil];
//}

- (IBAction)buttonDismiss:(id)sender
{
    [textViewFeedback resignFirstResponder];
    [self dismissViewControllerAnimated:YES completion:nil];
}
#pragma mark -  TextView Delegate method

- (void) textViewDidBeginEditing:(UITextView *)textView
{
    if ([textViewFeedback.text isEqualToString:@""])
    {
        submitButton.enabled = NO;
    }
    else
    {
        submitButton.enabled = YES;
    }

}

- (void) textViewDidEndEditing:(UITextView *)textView
{
    if ([textViewFeedback.text isEqualToString:@""])
    {
        submitButton.enabled = NO;

    } else
    {
        submitButton.enabled = YES;
    }
    [textView resignFirstResponder];

}

- (BOOL) textView:(UITextView *)textView shouldChangeTextInRange:(NSRange)range replacementText:(NSString *)text
{
   
    
    if (range.location >0)
    {
        submitButton.enabled = YES;
    }
    else
    {
        submitButton.enabled = NO;
    }
    return YES;
}


- (void) keyboardWillShow:(NSNotification *)note
{
    NSDictionary *userInfo = [note userInfo];
    CGSize kbSize = [[userInfo objectForKey:UIKeyboardFrameEndUserInfoKey] CGRectValue].size;
    NSLog(@"Keyboard Height: %f Width: %f", kbSize.height, kbSize.width);
    
    [UIView animateWithDuration:0.3 animations:^{
        bottomConstraint.constant = kbSize.height+20;
        [self.view setNeedsLayout];
        [borderView setNeedsLayout];
        [self.view layoutIfNeeded];
        [borderView layoutIfNeeded];
    }];
}

- (void) keyboardDidHide:(NSNotification *)note
{
    [UIView animateWithDuration:0.3 animations:^{
        bottomConstraint.constant = 30;
        [self.view setNeedsLayout];
        [borderView setNeedsLayout];
        [self.view layoutIfNeeded];
        [borderView layoutIfNeeded];
    }];
}

@end
