//
// Created by Marek Mikuliszyn on 23/10/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "RegisterByEmailResponse.h"
#import "JSONResponse.h"


@implementation RegisterByEmailResponse
{

@private
    NSString *_token;
}
@synthesize token = _token;

+ (id) fromJSON:(JSONResponse *)json
{
    return [[RegisterByEmailResponse alloc] initWithJSON:json];
}

- (id) initWithJSON:(JSONResponse *)json
{
    self = [super init];
    _token = json.dict[@"token"];
    return self;
}

- (BOOL) isValid
{
    return [self.token length] == 32;
}

@end