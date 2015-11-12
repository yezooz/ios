//
// Created by Marek Mikuliszyn on 16/08/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface Payload : NSObject

@property(nonatomic, copy) NSDictionary *dict;

+ (Payload *) withDictionary:(NSDictionary *)dict;

@end