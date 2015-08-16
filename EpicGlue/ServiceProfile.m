//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "ServiceProfile.h"
#import "Service.h"
#import "User.h"


@implementation ServiceProfile {

@private
    User *_user;
    Service *_service;
    NSString *_identifier;
    NSString *_friendlyName;
}
@synthesize user = _user;
@synthesize service = _service;
@synthesize identifier = _identifier;
@synthesize friendlyName = _friendlyName;

- (id)initWithJSON:(NSDictionary *)json {
    self = [super init];
    _identifier = [json objectForKey:@"identifier"];
    _friendlyName = [json objectForKey:@"friendly_name"];

    return self;
}

+ (ServiceProfile *)fromJSON:(NSDictionary *)json {
    return [[ServiceProfile alloc] initWithJSON:json];
}

@end