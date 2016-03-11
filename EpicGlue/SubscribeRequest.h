//
// Created by Marek Mikuliszyn on 10/09/15.
// Copyright (c) 2015-16 OnlyEpicApps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "Request.h"

@interface SubscribeRequest : NSObject <Request>

@property(nonatomic) NSNumber *sourceId;
@property(nonatomic) NSNumber *profileId;
@property(nonatomic) NSString *value;

@end