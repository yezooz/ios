//
//  FeedbackViewController.m
//  EpicGlue
//
//  Created by Infoenum02 on 07/10/15.
//  Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "FeedbackViewController.h"

static NSString *const kTextViewKey = @"Write here.";

@interface FeedbackViewController () <UITextViewDelegate,UITableViewDataSource,UITableViewDelegate>
{

    __weak IBOutlet UIButton *buttonUpDown;
    __weak IBOutlet UITableView *tableViewText;
    IBOutlet UIBarButtonItem *submitButton;
    IBOutlet UIBarButtonItem *backButton;
    IBOutlet NSLayoutConstraint *bottomConstraint;
    
    IBOutlet UILabel *labelMessage;
    
    IBOutlet UIView *borderView;
    IBOutlet UITextView *textViewFeedback;
    BOOL istabelViewHidden;
    NSArray *arrayTabledata;
//    IBOutlet UIButton *buttonSubmit;
}
@end

@implementation FeedbackViewController

- (void) viewDidLoad
{
    [super viewDidLoad];

    self.navigationController.navigationBar.titleTextAttributes = [NSDictionary dictionaryWithObject:[UIColor whiteColor] forKey:NSForegroundColorAttributeName];
    
    istabelViewHidden = YES;
    tableViewText.hidden = YES;
    tableViewText.separatorStyle = UITableViewCellSeparatorStyleNone;
    tableViewText.layer.cornerRadius = 5;
    tableViewText.layer.masksToBounds = YES;
    self.navigationItem.titleView.tintColor = [UIColor whiteColor];
    arrayTabledata = @[@"Suggest changes",@"Business Proposal",@"Just say 'hi'"];
    
    // Do any additional setup after loading the view.

    // BorderView Layer
//    borderView.layer.cornerRadius = 5;
//    borderView.layer.masksToBounds = YES;
//    borderView.layer.borderWidth = 2;
//    borderView.layer.borderColor = [UIColor darkGrayColor].CGColor;

    // TextView layer
    borderView.layer.cornerRadius = 10;
    borderView.layer.masksToBounds = YES;
    
//    textViewFeedback.layer.borderWidth = 2;
//    textViewFeedback.layer.borderColor = [UIColor darkGrayColor].CGColor;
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


-(void)viewWillAppear:(BOOL)animated
{
    [super viewWillAppear:animated];

    [self.view setNeedsLayout];
    [self.view layoutIfNeeded];

    [textViewFeedback becomeFirstResponder];
}
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    return arrayTabledata.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath;
{
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"Cell" forIndexPath:indexPath];
    cell.textLabel.text = arrayTabledata[indexPath.row];
    cell.textLabel.textColor = [UIColor whiteColor];
    
    if(indexPath.row % 2 == 0){
        cell.backgroundColor=[UIColor colorWithRed:49.0/255.0 green:57.0/255.0 blue:60.0/255.0 alpha:1];
    }
    else{
        cell.backgroundColor=[UIColor colorWithRed:42.0/255.0 green:49.0/255.0 blue:51/255.0 alpha:1];
    }
    
    return cell;
    
}

-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
    [self tableViewHidden:YES];
    labelMessage.text = arrayTabledata[indexPath.row];
}

-(void)tableViewHidden:(BOOL)enable
{

    [UIView animateWithDuration:0.5 animations:^{
        tableViewText.hidden = enable;
        istabelViewHidden = enable;

        if (enable) {
            [buttonUpDown setImage:[UIImage imageNamed:@"downArrow"] forState:UIControlStateNormal];
        }else
        {
            [buttonUpDown setImage:[UIImage imageNamed:@"upArrow"] forState:UIControlStateNormal];
            
        }
        [tableViewText reloadData];
    }];
}

#pragma mark - Button Actions
- (IBAction)buttonupdownArrow:(UIButton *)sender {
    
    [textViewFeedback resignFirstResponder];
    if (istabelViewHidden == YES)
    {
        [self tableViewHidden:NO];
    }
    else
    {
        [self tableViewHidden:YES];
    }
    
}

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
    [self tableViewHidden:YES];
    NSDictionary *userInfo = [note userInfo];
    CGSize kbSize = [[userInfo objectForKey:UIKeyboardFrameEndUserInfoKey] CGRectValue].size;
    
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
    [self tableViewHidden:YES];
    [UIView animateWithDuration:0.3 animations:^{
        bottomConstraint.constant = 30;
        [self.view setNeedsLayout];
        [borderView setNeedsLayout];
        [self.view layoutIfNeeded];
        [borderView layoutIfNeeded];
    }];
}

@end
