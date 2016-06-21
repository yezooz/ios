//
// Created by Marek Mikuliszyn on 20/06/16.
// Copyright (c) 2016 Only Epic Apps. All rights reserved.
//

import Foundation
import UIKit

struct Settings {
    static func colorsForService(service: Service) -> ItemColors {
        let baseColor = Settings.baseColorForService(service)

        let itemColors = ItemColors()
        itemColors.background = baseColor.colorWithAlphaComponent(0.1)
        itemColors.detailsBackground = baseColor.colorWithAlphaComponent(0.75);
        itemColors.buttonNormal = baseColor.colorWithAlphaComponent(1.0);
        itemColors.buttonActive = baseColor.colorWithAlphaComponent(1.0);

        return itemColors
    }

    static func baseColorForService(service: Service) -> UIColor {
        var RGB: [Float] = [0, 0, 0]

        switch service {
        case .Instagram:
            RGB = [18, 86, 136]
            break
        case .HackerNews:
            RGB = [255, 102, 0]
            break
        case .Kickstarter:
            RGB = [43, 222, 115]
            break
        case .ProductHunt:
            RGB = [255, 85, 47]
            break
        case .Reddit:
            RGB = [255, 69, 0]
            break
        case .Twitter:
            RGB = [29, 161, 242]
            break
        case .Facebook:
            RGB = [59, 89, 153]
            break
        case .YouTube:
            RGB = [230, 33, 23]
            break
        case .Tumblr:
            RGB = [54, 70, 93]
            break
        case .RSS:
            RGB = [255, 162, 0]
            break
        }

        return UIColor(colorLiteralRed: RGB[0], green: RGB[1], blue: RGB[2], alpha: 1)
    }

}
