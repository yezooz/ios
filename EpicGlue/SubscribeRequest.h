//
// Created by Marek Mikuliszyn on 10/09/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "Request.h"

@class Source;
@class ServiceProfile;


@interface SubscribeRequest : NSObject<Request>

@property (nonatomic) Source *source;
@property (nonatomic) ServiceProfile *profile;
@property (nonatomic) NSString *filter;
@property (nonatomic) NSString *value;

@end