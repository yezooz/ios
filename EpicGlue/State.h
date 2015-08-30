// General state class
//
// Created by Marek Mikuliszyn on 19/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>


@interface State : NSObject

@property(readonly) NSString *key;
@property(atomic) NSUserDefaults *userDefaults;

- (State *)initWithKey:(NSString *)key;

+ (State *)stateWithKey:(NSString *)key;

- (NSString *)getKey:(NSString *)suffix;

- (id)getForKey:(NSString *)key;

- (void)setObject:(id)obj forKey:(NSString *)key;

@end