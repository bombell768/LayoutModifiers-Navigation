//
//  Task2.swift
//  LayoutModifiers-Navigation
//
//  Created by Bartosz Strzecha on 24/08/2025.
//

import SwiftUI

enum Screen: Hashable {
    case settings
    case profile
}

struct Task2: View {
    @State private var path: [Screen] = []
    
    var body: some View {
        NavigationStack(path: $path) {
            HomeView {
                path.append(.settings)
            }
            .navigationTitle("Home")
            .navigationDestination(for: Screen.self) { screen in
                switch screen {
                case .settings:
                    SettingsView {
                        path.append(.profile)
                    }
                case .profile:
                    ProfileView {
                        path.removeAll()
                    }
                }
            }
        }
    }
}

#Preview {
    Task2()
}

struct HomeView: View {
    let goToSettings: () -> Void
    
    var body: some View {
        Button("Go to Settings", action: goToSettings)
            .buttonStyle(.borderedProminent)
        
    }
}

struct ProfileView: View {
    let goToHome: () -> Void
    
    var body: some View {
        
        Button("Go to Home", action: goToHome)
            .buttonStyle(.borderedProminent)
            .navigationTitle("Profile")
    }
}

struct SettingsView: View {
    let goToProfile: () -> Void
    
    var body: some View {
        
        Button("Go to Profile", action: goToProfile)
            .buttonStyle(.borderedProminent)
            .navigationTitle("Settings")
        
    }
}
