//
// Created by Marek Mikuliszyn on 23/10/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "LoginByEmailRequest.h"


@implementation LoginByEmailRequest {

@private
    NSString *_email;
    NSString *_password;
}
@synthesize email = _email;
@synthesize password = _password;

+ (id)fromJSON:(NSDictionary *)json {
    return [[LoginByEmailRequest alloc] initWithJSON:json];
}

- (id)initWithJSON:(NSDictionary *)json {
    self = [super init];
    _email = json[@"email"];
    _password = json[@"password"];
    
    return self;
}

- (BOOL)isValid {
    return [self.email length] > 0 && [self.password length] > 0;
}

@end