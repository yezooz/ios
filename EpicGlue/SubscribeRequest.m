//
// Created by Marek Mikuliszyn on 10/09/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "SubscribeRequest.h"
#import "Source.h"
#import "ServiceProfile.h"


@implementation SubscribeRequest {

@private
    NSNumber *_sourceId;
    NSNumber *_profileId;
    NSString *_value;
}
@synthesize sourceId = _sourceId;
@synthesize profileId = _profileId;
@synthesize value = _value;

+ (id)fromJSON:(NSDictionary *)json {
    return [[SubscribeRequest alloc] initWithJSON:json];
}

- (id)initWithJSON:(NSDictionary *)json {
    self = [super init];
    _sourceId = json[@"source_id"];
    _profileId = json[@"profile_id"];
    _value = json[@"value"];

    return self;
}

- (BOOL)isValid {
    return self.sourceId != nil;
}


@end