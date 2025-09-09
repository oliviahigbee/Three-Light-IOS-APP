//
//  Item.swift
//  ThreeLightExtraCreditProject-HIGBEE
//
//  Created by Olive Higbee on 9/9/25.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
