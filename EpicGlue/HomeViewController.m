//
//  HomeViewController.m
//  EpicGlue
//
//  Created by Infoenum02 on 05/10/15.
//  Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "HomeViewController.h"
#import "LoginviaEmailViewController.h"
#import "UserManager.h"

@interface HomeViewController ()

@end

@implementation HomeViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    self.navigationController.navigationBarHidden = YES;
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

- (IBAction)buttonLoginViaEmail:(UIButton *)sender
{
    LoginviaEmailViewController *loginController = [[self storyboard] instantiateViewControllerWithIdentifier:@"LoginviaEmailViewController"];
    loginController.modalTransitionStyle = UIModalTransitionStyleCrossDissolve;
    [self presentViewController:loginController animated:YES completion:nil];
    
    
}

@end
