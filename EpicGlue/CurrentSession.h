// Allows to interact with session
//
// Created by Marek Mikuliszyn on 16/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface CurrentSession : NSObject

@property(nonatomic) NSDictionary *currentUser;
@property(nonatomic) NSString *currentUserJSON;
@property(nonatomic) NSString *userToken;
@property(nonatomic) NSUInteger selectedSourceId;
@property(nonatomic) NSString *selectedServiceShortName;
@property(nonatomic) NSUInteger selectedSubscriptionId;
@property(nonatomic) BOOL onboardingComplete;
@property(nonatomic) NSUInteger selectedTopBarOption;
@property(nonatomic) NSUInteger selectedSideBarOption;
@property(nonatomic) NSArray *readItemIds;

+ (CurrentSession *) instance;

@end