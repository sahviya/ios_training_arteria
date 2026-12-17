//
//  Item.swift
//  App1
//
//  Created by Rocky Gorai on 17/12/26.
//



import Foundation
import SwiftData

@Model
final class Item {
    var taskName: String?
    var timestamp: Date

    init(taskName: String? = nil, timestamp: Date = Date()) {
        self.taskName = taskName
        self.timestamp = timestamp
    }
}

