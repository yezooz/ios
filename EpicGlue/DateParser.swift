//
//  DateParser.swift
//  EpicGlue
//
//  Created by Marek Mikuliszyn on 21/06/16.
//  Copyright © 2016 Only Epic Apps. All rights reserved.
//

import Foundation

struct DateParser {
    func dateFromString(dateString: String) -> NSDate? {
        if let date = self.dateFromString(dateString, format: "yyyy-MM-dd'T'HH:mm:ss.SSSZ") {
            return date
        }
        
        if let date = self.dateFromString(dateString, format: "yyyy-MM-dd'T'HH:mm:ssZ") {
            return date
        }
        
        return nil
    }
    
    func dateFromString(dateString: String, format: String) -> NSDate? {
        let formatter = NSDateFormatter()
        formatter.dateFormat = format
        formatter.locale = NSLocale(localeIdentifier: "en_US_POSIX")
        
        return formatter.dateFromString(dateString)
    }
}