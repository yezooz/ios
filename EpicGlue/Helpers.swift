//
//  Helpers.swift
//  EpicGlue
//
//  Created by Marek Mikuliszyn on 21/06/16.
//  Copyright © 2016 Only Epic Apps. All rights reserved.
//

import Foundation

struct Helpers {
    static func mediaSizeByString(name: String) -> MediaSize {
        if name == "large" {
            return .MediaSizeLarge
        }
        if name == "medium" {
            return .MediaSizeMedium
        }
        if name == "small" {
            return .MediaSizeSmall
        }
        
        return .MediaSizeUnknown
    }
}