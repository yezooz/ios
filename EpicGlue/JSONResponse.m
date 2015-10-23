//
// Created by Marek Mikuliszyn on 19/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "JSONResponse.h"
#import "APIError.h"


@implementation JSONResponse {

}

+ (JSONResponse *)fromJSON:json {
    if ([json objectForKey:@"data"] != nil) {
        if ([json isKindOfClass:[NSDictionary class]]) {
            return [[JSONResponse alloc] initWithDict:[json objectForKey:@"data"]];
        } else {
            return [[JSONResponse alloc] initWithArray:[json objectForKey:@"data"]];
        }
    } else if ([json objectForKey:@"error"] != nil) {
        return [[JSONResponse alloc] initWithDict:json];
    }
    return nil;
}

- (JSONResponse *)initWithArray:(NSArray *)array {
    self = [super init];
    if (self) {
        _array = array;
    }

    return self;
}

- (JSONResponse *)initWithDict:(NSDictionary *)dict {
    self = [super init];
    if (self) {
        _dict = dict;
    }

    return self;
}

- (BOOL)isError {
    return self.dict != nil && self.dict[@"error"] != nil;
}

- (APIError *)getError {
    if ([self isError]) {
        NSInteger code = 0;
        if (self.dict[@"error_code"] != nil) {
            code = [self.dict[@"error_code"] integerValue];
        }
        return [APIError errorWithDomain:@"api" code:code userInfo:self.dict];
    }

    return nil;
}


@end