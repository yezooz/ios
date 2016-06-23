//
// Created by Marek Mikuliszyn on 23/06/16.
// Copyright (c) 2016 Only Epic Apps. All rights reserved.
//

import Foundation

struct Source {
    let id: Int
    let subscriptions: Array // TODO: of what?
    let name: String
    let description: String
    let icon: String?
    let valueAllowed: Bool
    let valueHint: String?
    let value: String?
    let isLocked: Bool
    let counter: Counter

    init(json JSON: [String: AnyObject]) {
        self.id = json["id"] as! Int
        self.name = json["name"] as! String
        self.description = json["description"] as! String
        self.icon = json["icon"] as? String
        self.value = json["value"] as? String
        self.valueHint = json["value_hint"] as? String
        self.isLocked = json["is_locked"] as! Bool
        self.counter = Counter()

//        NSMutableArray *subs = [[NSMutableArray alloc] init];
//        for (NSDictionary *subDict in json[@"subscriptions"]) {
//            Subscription *s = [Subscription fromJSON:subDict];
//
//            [s.counter addObserver:self forKeyPath:@"value" options:NSKeyValueObservingOptionNew context:nil];
//
//            s.counter.value = [subDict[@"count"] integerValue];
//            [subs addObject:s];
//        }
//        _subscriptions = subs;
    }

//- (void)observeValueForKeyPath:(NSString *)keyPath
//ofObject:(id)object
//change:(NSDictionary *)change
//context:(void *)context
//{
//if ([keyPath isEqualToString:@"value"]) {
////        DDLogInfo(@"source|changed to %@", change[NSKeyValueChangeNewKey]);
//
//    self.counter.value = [change[NSKeyValueChangeNewKey] integerValue];
//}
//}
}