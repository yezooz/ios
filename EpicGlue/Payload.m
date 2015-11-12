//
// Created by Marek Mikuliszyn on 16/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "Payload.h"


@implementation Payload
{

@private
    NSDictionary *_dict;
}

@synthesize dict = _dict;

+ (Payload *) withDictionary:(NSDictionary *)dict
{
    Payload *payload = [[self alloc] init];
    payload.dict = dict;
    return payload;
}

@end