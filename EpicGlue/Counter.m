//
// Created by Marek Mikuliszyn on 26/09/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "Counter.h"


@implementation Counter {

}
- (instancetype)initWithValue:(NSNumber *)value {
    self = [super init];
    if (self) {
        self.value = value;
    }

    return self;
}

+ (instancetype)counterWithValue:(NSNumber *)value {
 return [[self alloc] initWithValue:value];
}

- (NSNumber *)get {
    return self.value;
}

- (void)set:(NSNumber *)v {

}

@end