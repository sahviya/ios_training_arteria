//  pr05
//
//  Created by Sahviya on 16/12/26.
//
import Foundation

enum TaskPriority: String, CaseIterable, Identifiable {

    case low = "Low"
    case medium = "Medium"
    case high = "High"

    var id: String {
        rawValue
    }
}

