//
//  Item.swift
//  xcode-panas
//
//  Created by Nuevo Usuario on 22/9/25.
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
