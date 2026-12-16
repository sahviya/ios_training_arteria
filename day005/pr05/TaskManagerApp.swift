//
//  TaskManagerApp.swift
//  pr05
//
//  Created by Sahviya on 16/12/26.
//

import SwiftUI
import SwiftData

@main
struct TaskManagerApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: TaskItem.self)
    }
}
