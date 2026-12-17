//
//  MyTaskManagerApp.swift
//  MyTaskManager
//
//  Created by Samruddi Ijari on 16/12/26.
//

import SwiftUI
import SwiftData
@main
struct MyTaskManagerApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: TaskItem.self)
    }
}
