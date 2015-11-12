//
// Created by Marek Mikuliszyn on 23/10/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "RefreshProfileResponse.h"
#import "User.h"
#import "JSONResponse.h"


@implementation RefreshProfileResponse
{

@private
    User *_user;
    NSDictionary *_userJSON;
}
@synthesize user = _user;

@synthesize userJSON = _userJSON;

+ (id) fromJSON:(JSONResponse *)json
{
    return [[RefreshProfileResponse alloc] initWithJSON:json];
}

- (id) initWithJSON:(JSONResponse *)json
{
    self = [super init];

    @try
    {
        _user = [User fromJSON:json.dict];
        _userJSON = json.dict;
    }
    @catch (NSException *ex)
    {

    }

    return self;
}

- (BOOL) isValid
{
    return _user != nil;
}

@end