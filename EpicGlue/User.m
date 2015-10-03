//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "User.h"
#import "Plan.h"


@implementation User {

@private
    int _userId;
    NSString *_username;
    Plan *_plan;
    NSString *_email;
    NSString *_facebookId;
    NSString *_twitterId;
    NSString *_instagramId;
}
@synthesize userId = _userId;
@synthesize username = _username;
@synthesize plan = _plan;
@synthesize email = _email;
@synthesize facebookId = _facebookId;
@synthesize twitterId = _twitterId;
@synthesize instagramId = _instagramId;

+ (User *)testUser {
    return [User fromJSON:@{
            @"id": @1,
            @"username": @"test",
            @"email": @"test@test.com",
            @"plan": @{
                @"name": @"Free",
                @"short_name": @"free",
                @"ttl": @0,
                @"ttl_description": @"24 hours",
                @"price": @0
            }
    }];
}

- (id)initWithJSON:(NSDictionary *)json {
    self = [super init];

    _userId = json[@"id"];
    _username = json[@"username"];
    _email = json[@"email"];
    _facebookId = json[@"facebook_id"];
    _twitterId = json[@"twitter_id"];
    _instagramId = json[@"instagram_id"];
    _plan = [Plan fromJSON:json[@"plan"]];

    return self;
}

+ (User *)fromJSON:(NSDictionary *)json {
    return [[User alloc] initWithJSON:json];
}

@end