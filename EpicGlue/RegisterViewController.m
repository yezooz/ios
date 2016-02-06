//
//  RegisterViewController.m
//  EpicGlue
//
//  Created by Infoenum02 on 05/10/15.
//  Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "RegisterViewController.h"
#import "ECSlidingViewController.h"
#import "ItemCollectionViewController.h"
#import "RightMenuViewController.h"
#import "RegisterByEmailRequest.h"
#import "Constants.h"
#import "DDLogMacros.h"
#import "Settings.h"
#import "APIError.h"
#import "AppDelegate.h"

@interface RegisterViewController () <UITextFieldDelegate>
{
    IBOutlet UITextField *textfieldEmail;
    IBOutlet UITextField *textfieldPassword;
    IBOutlet UITextField *textfieldConfirmPass;
    IBOutlet NSLayoutConstraint *scrolVIewConstraint;
    IBOutlet NSLayoutConstraint *viewConstraint;
}

@property(strong, nonatomic) IBOutlet UIButton *buttonAlreadyAccount;
@property(strong, nonatomic) IBOutlet UIButton *buttonRegister;


@end

@implementation RegisterViewController

- (void) viewDidLoad
{
    [super viewDidLoad];

    textfieldConfirmPass.delegate = self;
    textfieldEmail.delegate = self;
    textfieldPassword.delegate = self;

    _buttonAlreadyAccount.enabled = YES;
    _buttonRegister.enabled = YES;
    [textfieldEmail becomeFirstResponder];

    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self
                                                                          action:@selector(dismissKeyboard)];
    [self.view addGestureRecognizer:tap];

    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardWillChangeFrame:) name:UIKeyboardWillShowNotification object:nil];

    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardDidChangeFrame:) name:UIKeyboardWillHideNotification object:nil];

    [self setNotifications];
}

- (void) keyboardWillChangeFrame:(NSNotification *)notification
{
    CGFloat height = [notification.userInfo[UIKeyboardFrameEndUserInfoKey] CGRectValue].size.height;
    CGFloat animationDuration = [notification.userInfo[UIKeyboardAnimationDurationUserInfoKey] floatValue];
    NSInteger animationOption = [notification.userInfo[UIKeyboardAnimationCurveUserInfoKey] integerValue] << 16;

    [UIView animateWithDuration:animationDuration delay:0 options:(UIViewAnimationOptions) animationOption animations:^
    {
        viewConstraint.constant = height - 49;
        [textfieldEmail setNeedsLayout];
        [textfieldEmail layoutIfNeeded];
        [textfieldPassword setNeedsLayout];
        [textfieldPassword layoutIfNeeded];
        [textfieldConfirmPass setNeedsLayout];
        [textfieldConfirmPass layoutIfNeeded];
    }                completion:^(BOOL finished)
    {
    }];
}

- (void) keyboardDidChangeFrame:(NSNotification *)notification
{
    CGFloat animationDuration = [notification.userInfo[UIKeyboardAnimationDurationUserInfoKey] floatValue];
    NSInteger animationOption = [notification.userInfo[UIKeyboardAnimationCurveUserInfoKey] integerValue] << 16;

    [UIView animateWithDuration:animationDuration delay:0 options:(UIViewAnimationOptions) animationOption animations:^
    {
        viewConstraint.constant = 0;
        [textfieldEmail setNeedsLayout];
        [textfieldEmail layoutIfNeeded];
        [textfieldPassword setNeedsLayout];
        [textfieldPassword layoutIfNeeded];
        [textfieldConfirmPass setNeedsLayout];
        [textfieldConfirmPass layoutIfNeeded];
    }                completion:^(BOOL finished)
    {
    }];
}

- (void) dismissKeyboard
{
    [textfieldEmail resignFirstResponder];
    [textfieldPassword resignFirstResponder];
    [textfieldConfirmPass resignFirstResponder];
}

#pragma mark - Button Actions

- (IBAction)buttonRegister:(UIButton *)sender
{
    NSString *emailRegex = @"[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,4}";
    NSPredicate *emailPredicate = [NSPredicate predicateWithFormat:@"SELF MATCHES %@", emailRegex];
    NSString *messagealert;
    if ([textfieldEmail.text isEqualToString:@""])
    {
        messagealert = @"Email field is required ! ";
    }
    else if (![emailPredicate evaluateWithObject:textfieldEmail.text])
    {
        messagealert = @"Email not valid !";
    }
    else if ([textfieldPassword.text isEqualToString:@""])
    {
        messagealert = @"Password field is required !";
    }
    else if ([textfieldPassword.text length] < 8)
    {
        messagealert = @"Password must be 8 characters";

    }
    else if (![textfieldPassword.text isEqualToString:textfieldConfirmPass.text])
    {
        messagealert = @"Password not matched !";
    }
    else
    {
        [[NSNotificationCenter defaultCenter] postNotificationName:ENRegisterByEmailRequest object:[RegisterByEmailRequest fromJSON:@{
                @"email" : textfieldEmail.text,
                @"password" : textfieldPassword.text
        }]];
    }

    if (messagealert)
    {
        UIAlertView *alertView = [[UIAlertView alloc] initWithTitle:@"Error"
                                                            message:messagealert
                                                           delegate:nil
                                                  cancelButtonTitle:@"OK"
                                                  otherButtonTitles:nil,
                                                                    nil];
        [alertView show];
    }

}

- (IBAction)buttonAlreadyAccount:(UIButton *)sender
{
    [self.navigationController popViewControllerAnimated:YES];
}

- (BOOL) textFieldShouldReturn:(UITextField *)textField
{
    [textfieldEmail resignFirstResponder];
    [textfieldPassword resignFirstResponder];
    [textfieldConfirmPass resignFirstResponder];

    return YES;
}

- (void) setNotifications
{
    [[NSNotificationCenter defaultCenter] addObserverForName:ENRegisterByEmailSuccess
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification)
                                                  {
                                                      DDLogInfo(@"%@", ENRegisterByEmailSuccess);

                                                      [self transition];
                                                  }];

    [[NSNotificationCenter defaultCenter] addObserverForName:ENRegisterByEmailFailure
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification)
                                                  {
                                                      DDLogInfo(@"%@", ENRegisterByEmailFailure);

                                                      APIError *err = notification.object;

                                                      UIAlertView *alertView = [[UIAlertView alloc] initWithTitle:@"Error" message:err.localizedDescription delegate:nil cancelButtonTitle:@"OK" otherButtonTitles:nil, nil];
                                                      [alertView show];
                                                  }];
}

- (void) transition
{
     AppDelegate *appdelegate =(AppDelegate *)[[UIApplication sharedApplication]delegate];
    
    // Check iPad and iPhone
    UIStoryboard *storyboard = [UIStoryboard storyboardWithName:@"Main" bundle:nil];
    UINavigationController *rootViewController = (UINavigationController *) [storyboard instantiateViewControllerWithIdentifier:@"ItemCollectionViewController"];
    NSArray *viewControllers = rootViewController.viewControllers;

    ItemCollectionViewController *itemVewController = [viewControllers firstObject];
    RightMenuViewController *rightViewController = (RightMenuViewController *) [storyboard instantiateViewControllerWithIdentifier:@"RightMenuViewController"];
    CGRect screenRect = [[UIScreen mainScreen] bounds];
    CGFloat screenwidth = screenRect.size.width;
    if ([UIDevice currentDevice].userInterfaceIdiom == UIUserInterfaceIdiomPad)
    {
        // For iPad Only...

        UISplitViewController *_splitController = [[UISplitViewController alloc] init];
        _splitController.viewControllers = @[rootViewController, rightViewController];

        if ([_splitController respondsToSelector:@selector(setPreferredDisplayMode:)])
        {
            _splitController.preferredDisplayMode = UISplitViewControllerDisplayModeAllVisible;

            if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad)
            {
                UIInterfaceOrientation orientation = [[UIApplication sharedApplication] statusBarOrientation];
                if (orientation == UIInterfaceOrientationPortrait || orientation == UIInterfaceOrientationPortraitUpsideDown)
                {
                    // portrait
                    _splitController.preferredPrimaryColumnWidthFraction = 0.65;
                    _splitController.maximumPrimaryColumnWidth = _splitController.view.frame.size.width;
                }
                else
                {
                    // landscape
                    _splitController.preferredPrimaryColumnWidthFraction = 0.74;
                    _splitController.maximumPrimaryColumnWidth = _splitController.view.frame.size.width;
                }
                _splitController.modalTransitionStyle = UIModalTransitionStyleCrossDissolve;
                [self presentViewController:_splitController animated:YES completion:nil];
                itemVewController.splitViewController = _splitController;
            }
        }
    }
    else
    {
        // For iphone Only..
        appdelegate.slidingController = [ECSlidingViewController slidingWithTopViewController:rootViewController];
        appdelegate.slidingController.underRightViewController = appdelegate.rightViewController;
        
        rootViewController.view.layer.shadowOpacity = 1.0f;
        rootViewController.view.layer.shadowRadius = 10.0f;
        rootViewController.view.layer.shadowColor = [UIColor blackColor].CGColor;
        
        UIInterfaceOrientation orientation = [[UIApplication sharedApplication] statusBarOrientation];
        if (orientation == UIInterfaceOrientationPortrait || orientation == UIInterfaceOrientationPortraitUpsideDown)
        {
            appdelegate.slidingController.anchorLeftRevealAmount=appdelegate.slidingController.view.frame.size.width-(appdelegate.slidingController.view.frame.size.width/4);
        }
        else
        {
            appdelegate.slidingController.anchorLeftRevealAmount=appdelegate.slidingController.view.frame.size.width-(appdelegate.slidingController.view.frame.size.width/4);
        }
        
        [rootViewController.view addGestureRecognizer:appdelegate.slidingController.panGesture];
        appdelegate.slidingController.modalTransitionStyle = UIModalTransitionStyleCrossDissolve;
        [self presentViewController:appdelegate.slidingController animated:YES completion:nil];
       
    }
}

@end
