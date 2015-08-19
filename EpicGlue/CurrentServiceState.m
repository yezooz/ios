//
// Created by Marek Mikuliszyn on 16/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "CurrentServiceState.h"
#import "Settings.h"

static NSString *ServiceIdKey = @"serviceId";

@implementation CurrentServiceState {

}

- (NSString *)getServiceId {
    return [self getForKey:ServiceIdKey];
}

- (void)setServiceId:(NSString *)serviceId {
    [self setObject:serviceId forKey:ServiceIdKey];
}

@end