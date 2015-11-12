//
// Created by Marek Mikuliszyn on 23/10/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "RegisterByEmailRequest.h"


@implementation RegisterByEmailRequest
{

@private
    NSString *_password;
    NSString *_email;
}
@synthesize password = _password;
@synthesize email = _email;

+ (id) fromJSON:(NSDictionary *)json
{
    return [[RegisterByEmailRequest alloc] initWithJSON:json];
}

- (id) initWithJSON:(NSDictionary *)json
{
    self = [super init];
    _email = json[@"email"];
    _password = json[@"password"];

    return self;
}

- (BOOL) isValid
{
    return [self.email length] > 0 && [self.password length] > 0;
}

@end