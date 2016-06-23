//
// Created by Marek Mikuliszyn on 23/06/16.
// Copyright (c) 2016 Only Epic Apps. All rights reserved.
//

import Foundation
import SwiftyJSON

protocol Request {
    static func fromJSON(JSON: JSON)

    init(JSON: JSON)

    func isValid() -> Bool
}