//
// Created by Marek Mikuliszyn on 10/09/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "Request.h"


@interface UnsubscribeRequest : NSObject <Request>

@property(nonatomic, copy) NSNumber *userSubId;

@end