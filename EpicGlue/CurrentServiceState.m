//
// Created by Marek Mikuliszyn on 16/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "CurrentServiceState.h"
#import "Settings.h"


@implementation CurrentServiceState {

}

- (void)setServiceId:(NSString *)serviceId {
    [self setObject:serviceId forKey:@"serviceId"];
}

@end