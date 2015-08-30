// Store and read from session current service
//
// Created by Marek Mikuliszyn on 16/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "State.h"


@interface CurrentServiceState : State

- (NSString *)getServiceId;

- (void)setServiceId:(NSString *)serviceId;

@end