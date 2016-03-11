//
// Created by Marek Mikuliszyn on 22/06/15.
// Copyright (c) 2015-16 OnlyEpicApps. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "Model.h"


@interface Plan : Model

@property(readonly) NSString *name;
@property(readonly) NSString *shortName;
@property(readonly) NSString *planDescription;
@property(readonly) NSNumber *ttl;
@property(readonly) NSString *ttlDescription;
@property(readonly) NSNumber *price;

@end