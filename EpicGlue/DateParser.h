// Converting "2013-04-18T08:49:58.157+0000" to NSDate
//
// Created by Marek Mikuliszyn on 19/06/15.
// Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <Foundation/Foundation.h>


@interface DateParser : NSObject

+ (NSDate *) dateFromString:(NSString *)string;

@end