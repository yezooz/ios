// State protocol
//
// Created by Marek Mikuliszyn on 16/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "Session.h"

@protocol State <Session>

- (id <State>)get;

- (void)set:(id <State>)obj;

@end