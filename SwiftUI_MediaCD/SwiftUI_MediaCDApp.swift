//
//  SwiftUI_MediaCDApp.swift
//  SwiftUI_MediaCD
//
//  Created by Pedro Iperti on 31/7/25.
//

import SwiftUI

@main
struct SwiftUI_MediaCDApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
