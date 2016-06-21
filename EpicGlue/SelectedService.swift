//
//  SelectedService.swift
//  EpicGlue
//
//  Created by Marek Mikuliszyn on 21/06/16.
//  Copyright © 2016 Only Epic Apps. All rights reserved.
//

import Foundation

struct SelectedService {
    let service: Service
    let source: Source
    let subscription: Subscription
    
    init(service: Service, source: Source, subscription: Subscription) {
        self.service = service
        self.source = source
        self.subscription = subscription
    }
}