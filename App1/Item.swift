//
//  Item.swift
//  App1
//
//  Created by Samruddi Ijari on 17/12/26.
//

import Foundation
import SwiftData

@Model
final class Item {
    var name:String
    var timestamp: Date
    
    init( name:String ,timestamp: Date=Date()) {
        self.name=name
        self.timestamp = timestamp
    }
}
