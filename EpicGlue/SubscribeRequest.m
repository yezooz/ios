//
// Created by Marek Mikuliszyn on 10/09/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "SubscribeRequest.h"
#import "Source.h"
#import "ServiceProfile.h"


@implementation SubscribeRequest {

@private
    Source *_source;
    ServiceProfile *_profile;
    NSString *_filter;
    NSString *_value;
}
@synthesize source = _source;
@synthesize profile = _profile;
@synthesize filter = _filter;
@synthesize value = _value;

- (BOOL)validate {
    if (self.source == nil) {
        return NO;
    }

    return YES;
}

@end