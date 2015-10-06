//
//  LoginviaEmailViewController.m
//  EpicGlue
//
//  Created by Infoenum02 on 05/10/15.
//  Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "LoginviaEmailViewController.h"
#import "RegisterViewController.h"
#import "ItemCollectionViewController.h"
#import "RightMenuViewController.h"
#import "ECSlidingViewController.h"

@interface LoginviaEmailViewController ()
{

    IBOutlet UILabel *labelErrorEmail;
    IBOutlet UILabel *labelErrorPassword;

    IBOutlet UITextField *textfieldEmail;
    IBOutlet UITextField *textfieldPassword;

}
@end

@implementation LoginviaEmailViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    
    labelErrorEmail.hidden = YES;
    labelErrorPassword.hidden = YES;
    textfieldEmail.text =@"raza@gmail.com";
    textfieldPassword.text = @"12345678";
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


#pragma mark - ButtonActions
- (IBAction)buttonLogin:(UIButton *)sender
{
    NSString *emailRegex = @"[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,4}";
    NSPredicate *emailPredicate = [NSPredicate predicateWithFormat:@"SELF MATCHES %@",emailRegex];
    if ([textfieldEmail.text isEqualToString:@""])
    {
        labelErrorEmail.hidden  = NO;
        labelErrorEmail.text = @"Email field is required ! ";
    }
   else if ([emailPredicate evaluateWithObject:textfieldEmail.text] == NO)
   {
       labelErrorEmail.hidden  = NO;
       labelErrorEmail.text = @"Email not valid ! ";
       
    }
   else if ([textfieldPassword.text isEqualToString:@""])
    {
        labelErrorPassword.hidden = NO;
        labelErrorEmail.hidden  = YES;
        labelErrorPassword.text = @"Password field is required !";
    }
    else if ([textfieldPassword.text length]<8)
    {
        labelErrorPassword.hidden = NO;
        labelErrorEmail.hidden  = YES;
        labelErrorPassword.text = @"Password must be 8 characters";

    }
    else
    {
        labelErrorEmail.hidden = YES;
        labelErrorPassword.hidden = YES;
        
        // Check iPad and iPhone
        UIStoryboard *storyboard = [UIStoryboard storyboardWithName:@"Main" bundle:nil];
        UINavigationController *rootViewController = (UINavigationController *)[storyboard instantiateViewControllerWithIdentifier:@"ItemCollectionViewController"];
        NSArray *viewControllers = rootViewController.viewControllers;
        
        ItemCollectionViewController *itemVewController = [viewControllers firstObject];
        RightMenuViewController *rightViewController = [storyboard instantiateViewControllerWithIdentifier:@"RightMenuViewController"];
        
        if ([UIDevice currentDevice].userInterfaceIdiom == UIUserInterfaceIdiomPad) {
            // For iPad Only...
            
            UISplitViewController *_splitController = [[UISplitViewController alloc] init];
            _splitController.viewControllers = [NSArray arrayWithObjects:rootViewController, rightViewController, nil];
            
            if ([_splitController respondsToSelector:@selector(setPreferredDisplayMode:)]){
                _splitController.preferredDisplayMode = UISplitViewControllerDisplayModeAllVisible;
                
                if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad) {
                    UIInterfaceOrientation orientation = [[UIApplication sharedApplication] statusBarOrientation];
                    if (orientation == UIInterfaceOrientationPortrait || orientation == UIInterfaceOrientationPortraitUpsideDown) {
                        // portrait
                        _splitController.preferredPrimaryColumnWidthFraction = 0.65;
                        _splitController.maximumPrimaryColumnWidth = _splitController.view.frame.size.width;
                    }
                    else {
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
            ECSlidingViewController *slidingController = [ECSlidingViewController slidingWithTopViewController:rootViewController];
            slidingController.underRightViewController = rightViewController;
            // configure anchored layout
            //        slidingController.anchorRightPeekAmount  = 100;
            slidingController.anchorLeftRevealAmount = 250;
            [rootViewController.view addGestureRecognizer:slidingController.panGesture];
            slidingController.modalTransitionStyle = UIModalTransitionStyleCrossDissolve;
            [self presentViewController:slidingController animated:YES completion:nil];
        }
    }
    
}

- (IBAction)buttonDonthaveanAccount:(UIButton *)sender
{
    RegisterViewController *registerController = [[self storyboard] instantiateViewControllerWithIdentifier:NSStringFromClass([RegisterViewController class])];
    [self.navigationController pushViewController:registerController animated:YES];
    
}

@end
