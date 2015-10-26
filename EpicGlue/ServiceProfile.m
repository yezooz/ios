//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "ServiceProfile.h"
#import "Service.h"
#import "User.h"


@implementation ServiceProfile {

@private
    NSString *_identifier;
    NSString *_friendlyName;
    NSNumber *_profileId;
}
@synthesize identifier = _identifier;
@synthesize friendlyName = _friendlyName;

@synthesize profileId = _profileId;

- (id)initWithJSON:(NSDictionary *)json {
    self = [super init];
    _profileId = json[@"id"];
    _identifier = json[@"identifier"];
    _friendlyName = json[@"friendly_name"];

    return self;
}

+ (ServiceProfile *)fromJSON:(NSDictionary *)json {
    return [[ServiceProfile alloc] initWithJSON:json];
}

@end