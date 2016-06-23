//
// Created by Marek Mikuliszyn on 23/06/16.
// Copyright (c) 2016 Only Epic Apps. All rights reserved.
//

import Foundation

extension UIColor {
    convenience init(red: Int, green: Int, blue: Int) {
        UIColor(colorLiteralRed: Float(red), green: Float(green), blue: Float(blue), alpha: 1.0)
    }

    convenience init(red: Int, green: Int, blue: Int, alpha: Float) {
        UIColor(colorLiteralRed: Float(red), green: Float(green), blue: Float(blue), alpha: alpha)
    }
}