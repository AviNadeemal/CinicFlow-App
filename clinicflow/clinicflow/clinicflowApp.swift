//
//  clinicflowApp.swift
//  clinicflow
//
//  Created by Gamika Punsisi on 2026-03-04.
//

import SwiftUI
import Combine
import CoreData // FIX: Added to resolve 'viewContext' errors

// MARK: - App State
class AppState: ObservableObject {
    @Published var isLoggedIn: Bool = false
    @Published var selectedTab: Int = 0
    @Published var currentUser: String? = nil
}

@main
struct clinicflowApp: App {
    // StateObject to manage the lifecycle of our app state
    @StateObject private var appState = AppState()
    
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            // Check login status to determine the root view
            if appState.isLoggedIn {
                ContentView()
                    .environmentObject(appState)
                    .environment(\.managedObjectContext, persistenceController.container.viewContext)
            } else {
                SplashView()
                    .environmentObject(appState)
                    .environment(\.managedObjectContext, persistenceController.container.viewContext)
            }
        }
    }
}
