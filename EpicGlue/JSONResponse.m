//
// Created by Marek Mikuliszyn on 19/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "JSONResponse.h"


@implementation JSONResponse {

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

- (id)getResponse {
    if (self.array != nil) {
        return self.array;
    }

    return self.dict;
}

@end