//
// Created by Marek Mikuliszyn on 23/06/16.
// Copyright (c) 2016 Only Epic Apps. All rights reserved.
//

import Foundation

struct Service {
    let serviceId: Int
    let category: ServiceCategory
    let sources: [Source]
    let shortName: String
    let name: String
    let description: String
    let icon: String?
    let isLocked: Bool
    let isLockedOriginally: Bool
    let unlockUrl: NSURL
    let userId: String?
    let username: String?
    let counter: Counter

    init(json: [String:AnyObject]) {
        self.serviceId = json["id"] as! Int
        self.category = ServiceCategory(json: json["category"] as! [String:AnyObject])
        self.shortName = json["short_name"] as! String
        self.name = json["name"] as! String
        self.description = json["description"] as! String
        self.icon = json["icon"] as? String
        self.isLocked = json["is_locked"] as! Bool
        self.isLockedOriginally = json["is_locked_originally"] as! Bool
        self.userId = json["user_id"] as? String
        self.username = json["username"] as? String

        self.counter = Counter()

        // TODO: add observers
//        NSMutableArray *sources = [NSMutableArray array];
//        for (NSDictionary *serviceJSON in json[@"sources"]) {
//            Source *source = [Source fromJSON:serviceJSON];
//            [source.counter addObserver:self forKeyPath:@"value" options:NSKeyValueObservingOptionNew | NSKeyValueObservingOptionOld context:nil];
//
//            [sources addObject:source];
//        }
//        _sources = sources;
    }

//- (void)observeValueForKeyPath:(NSString *)keyPath
//ofObject:(id)object
//change:(NSDictionary *)change
//context:(void *)context
//{
//if ([keyPath isEqualToString:@"value"]) {
//    NSInteger old = 0;
//    if (change[NSKeyValueChangeOldKey] != [NSNull null]) {
//        old = [change[NSKeyValueChangeOldKey] integerValue];
//    }
//    NSInteger new = [change[NSKeyValueChangeNewKey] integerValue];
//
//    if (old == new) {
//        return;
//    }
//
////        DDLogInfo(@"service|changed from %@ to %@", change[NSKeyValueChangeOldKey], change[NSKeyValueChangeNewKey]);
//
//    if (self.counter.value == 0) {
////            DDLogInfo(@"%@.value = %ld", self.shortName, [new longValue]);
//        self.counter.value = new;
//    } else {
////            DDLogInfo(@"%@.value = %ld + (%ld - %ld)", self.shortName, [self.counter.value longValue], [new longValue], [old longValue]);
//        self.counter.value = self.counter.value + (new - old);
//    }
//}
//}
}