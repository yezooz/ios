//
// Created by Marek Mikuliszyn on 19/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import "State.h"


@implementation State {

}
- (State *)initWithKey:(NSString *)key {
    self = [super init];
    if (self) {
        _key = key;
        _userDefaults = [NSUserDefaults standardUserDefaults];
    }

    return self;
}

+ (State *)stateWithKey:(NSString *)key {
    return [[self alloc] initWithKey:key];
}

- (NSString *)getKey:(NSString *)suffix {
    return [NSString stringWithFormat:@"%@_%@", self.key, suffix];
}

- (id)getForKey:(NSString *)key {
    NSString *value = [self.userDefaults objectForKey:[self getKey:key]];

    if ([value isKindOfClass:[NSString class]] && [value isEqualToString:@""]) {
        return nil;
    }

    return value;
}

- (void)setObject:(id)obj forKey:(NSString *)key {
    [self.userDefaults setObject:obj forKey:[self getKey:key]];
}


@end
