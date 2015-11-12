//
// Created by Marek Mikuliszyn on 23/10/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "Request.h"


@interface RegisterByEmailRequest : NSObject <Request>

@property(nonatomic, copy) NSString *email;
@property(nonatomic, copy) NSString *password;

@end