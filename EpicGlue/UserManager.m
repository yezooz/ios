//
// Created by Marek Mikuliszyn on 10/09/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <CocoaLumberjack/DDLogMacros.h>
#import "UserManager.h"
#import "Plan.h"
#import "User.h"
#import "Constants.h"
#import "Settings.h"
#import "CurrentSession.h"
#import "UserClient.h"
#import "RegisterByEmailRequest.h"
#import "LoginByEmailRequest.h"
#import "LoginByEmailResponse.h"
#import "RefreshProfileResponse.h"
#import "RegisterByEmailResponse.h"


@implementation UserManager
{

@private

}

+ (UserManager *) instance
{
    static UserManager *_instance = nil;

    @synchronized (self)
    {
        if (_instance == nil)
        {
            _instance = [[self alloc] init];

            [_instance setNotifications];

            if ([_instance isLoggedIn])
            {
                [[NSNotificationCenter defaultCenter] postNotificationName:ENRefreshProfileRequest object:nil];
            }
        }
    }

    return _instance;
}

- (bool) isLoggedIn
{
    return [[CurrentSession instance] userToken] != nil;
}

- (void) logout
{
    [[CurrentSession instance] setCurrentUser:nil];
    [[CurrentSession instance] setUserToken:nil];
}

- (BOOL) hasCompletedOnboarding
{
    return [[CurrentSession instance] onboardingComplete];
}

- (void) onboardingComplete
{
    return [[CurrentSession instance] setOnboardingComplete:YES];
}

- (void) setSelectedSourceId:(NSUInteger)sourceId service:(NSString *)service andSubscriptionId:(NSUInteger)subscriptionId
{
    CurrentSession *session = [CurrentSession instance];
    [session setSelectedSourceId:sourceId];
    [session setSelectedServiceShortName:service];
    [session setSelectedSubscriptionId:subscriptionId];
}

- (User *) user
{
    return [User fromJSON:[[CurrentSession instance] currentUser]];
}

- (NSString *) token
{
    return [[CurrentSession instance] userToken];
}

- (void) setNotifications
{
    [[NSNotificationCenter defaultCenter] addObserverForName:ENRefreshProfileRequest
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification)
                                                  {
                                                      DDLogInfo(@"%@", ENRefreshProfileRequest);
                                                      [[UserClient instance] me];
                                                  }];

    [[NSNotificationCenter defaultCenter] addObserverForName:ENRefreshProfileSuccess
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification)
                                                  {
                                                      DDLogInfo(@"%@", ENRefreshProfileSuccess);
                                                      if ([notification.object isKindOfClass:[RefreshProfileResponse class]])
                                                      {
                                                          RefreshProfileResponse *res = notification.object;
                                                          [[CurrentSession instance] setCurrentUser:res.userJSON];

                                                          [[NSNotificationCenter defaultCenter] postNotificationName:ENRefreshProfileDone object:nil];
                                                      } else
                                                      {
                                                          DDLogError(@"%@", @"Object is not RefreshProfileSuccess");
                                                      }
                                                  }];

    [[NSNotificationCenter defaultCenter] addObserverForName:ENRegisterByEmailRequest
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification)
                                                  {
                                                      DDLogInfo(@"%@", ENRegisterByEmailRequest);
                                                      if ([notification.object isKindOfClass:[RegisterByEmailRequest class]])
                                                      {
                                                          RegisterByEmailRequest *req = notification.object;
                                                          [[UserClient instance] registerViaEmail:req.email andPassword:req.password];
                                                      } else
                                                      {
                                                          DDLogError(@"%@", @"Object is not RegisterByEmailRequest");
                                                      }
                                                  }];

    [[NSNotificationCenter defaultCenter] addObserverForName:ENRegisterByEmailSuccess
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification)
                                                  {
                                                      DDLogInfo(@"%@", ENRegisterByEmailSuccess);
                                                      if ([notification.object isKindOfClass:[RegisterByEmailResponse class]])
                                                      {
                                                          RegisterByEmailResponse *res = notification.object;
                                                          [[CurrentSession instance] setUserToken:res.token];
                                                      } else
                                                      {
                                                          DDLogError(@"%@", @"Object is not RegisterByEmailResponse");
                                                      }
                                                  }];

    [[NSNotificationCenter defaultCenter] addObserverForName:ENLoginByEmailRequest
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification)
                                                  {
                                                      DDLogInfo(@"%@", ENLoginByEmailRequest);
                                                      if ([notification.object isKindOfClass:[LoginByEmailRequest class]])
                                                      {
                                                          LoginByEmailRequest *req = notification.object;
                                                          [[UserClient instance] loginViaEmail:req.email andPassword:req.password];
                                                      } else
                                                      {
                                                          DDLogError(@"%@", @"Object is not LoginByEmailRequest");
                                                      }
                                                  }];

    [[NSNotificationCenter defaultCenter] addObserverForName:ENLoginByEmailSuccess
                                                      object:nil
                                                       queue:nil
                                                  usingBlock:^(NSNotification *notification)
                                                  {
                                                      DDLogInfo(@"%@", ENLoginByEmailSuccess);

                                                      [[NSNotificationCenter defaultCenter] postNotificationName:ENRefreshProfileRequest object:nil];

                                                      if ([notification.object isKindOfClass:[LoginByEmailResponse class]])
                                                      {
                                                          LoginByEmailResponse *res = notification.object;
                                                          [[CurrentSession instance] setUserToken:res.token];
                                                      } else
                                                      {
                                                          DDLogError(@"%@", @"Object is not LoginByEmailResponse");
                                                      }
                                                  }];
}

@end