//
//  ContentView.swift
//  clinicflow
//
//  Created on 2026-03-04.
//

import SwiftUI // FIX: Required for 'View', 'EnvironmentObject', and 'TabView'
import Combine

struct ContentView: View {
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        TabView(selection: $appState.selectedTab) {
            
            // Tab 1: Home Dashboard
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .tag(0)
            
            // Tab 2: Alerts/Notifications
            NotificationsView()
                .tabItem {
                    Label("Alerts", systemImage: "bell.fill")
                }
                .tag(1)
            
            // Tab 3: Queue Status
            QueueStatusView()
                .tabItem {
                    Label("Queue", systemImage: "person.3.sequence.fill")
                }
                .tag(2)
            
            // Tab 4: Profile
            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person.crop.circle")
                }
                .tag(3)
        }
        .tint(.cfBlue)
    }
}

#Preview {
    ContentView()
        .environmentObject(AppState())
}
