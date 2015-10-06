//
//  RegisterViewController.m
//  EpicGlue
//
//  Created by Infoenum02 on 05/10/15.
//  Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "RegisterViewController.h"

@interface RegisterViewController ()
{

    IBOutlet UITextField *textfieldEmail;
    IBOutlet UITextField *textfieldPassword;
    IBOutlet UITextField *textfieldConfirmPass;

}
@end

@implementation RegisterViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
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

- (IBAction)buttonRegister:(UIButton *)sender
{
    NSString *emailRegex = @"[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,4}";
    NSPredicate *emailPredicate = [NSPredicate predicateWithFormat:@"SELF MATCHES %@",emailRegex];
    NSString *messagealert;
    if ([textfieldEmail.text isEqualToString:@""])
    {
        messagealert = @"Email field is required ! ";
    }
    else if ([emailPredicate evaluateWithObject:textfieldEmail.text] == NO)
    {
        messagealert = @"Email not valid !";
    }
    else if ([textfieldPassword.text isEqualToString:@""])
    {
        messagealert = @"Password field is required !";
    }
    else if ([textfieldPassword.text length]<8)
    {
        messagealert = @"Password must be 8 characters";
        
    }
    else if(![textfieldPassword.text isEqualToString:textfieldConfirmPass.text])
    {
        messagealert = @"Password not matched !";
    }
    else
    {
        
    }
    if (messagealert)
    {
        UIAlertView *alertView = [[UIAlertView alloc] initWithTitle:@"Error"
                                                            message:messagealert delegate:nil cancelButtonTitle:@"OK" otherButtonTitles:nil, nil];
        [alertView show];
    }

    
}

- (IBAction)buttonAlreadyAccount:(UIButton *)sender
{
    [self.navigationController popViewControllerAnimated:YES];
}




@end
