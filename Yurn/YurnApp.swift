//
//  YurnApp.swift
//  Yurn
//
//  Created by Karl Cridland on 28/03/2026.
//

import SwiftUI
import CoreData

@main
struct YurnApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            HomeView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
