//
//  Task4.swift
//  LayoutModifiers-Navigation
//
//  Created by Bartosz Strzecha on 24/08/2025.
//

import SwiftUI

enum Route: Hashable {
    case settings
}

struct Task4: View {
    @State private var path: [Route] = []
    
    var body: some View {
        NavigationStack(path: $path) {
            Text("Welcome!")
                .font(.title3)
                .navigationTitle("My App")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button {
                            path.append(.settings)
                        } label: {
                            Label("Settings", systemImage: "gearshape")
                        }
                    }
                }
                .toolbarBackground(.blue, for: .navigationBar)
                .toolbarBackgroundVisibility(.visible, for: .navigationBar)
                .toolbarColorScheme(.dark, for: .navigationBar)
                .navigationDestination(for: Route.self) { route in
                    switch route {
                    case .settings:
                        SettingsView2 {
                            path.removeAll()
                        }
                    }
                }
        }
    }
}

struct SettingsView2: View {
    let goBack: () -> Void
    
    var body: some View {
        
        VStack(alignment: .leading, spacing: 16) {
            Text("Settings")
                .font(.largeTitle).bold()
            Text("Navigation bar is hidden on this screen. Use the custom close button to go back.")
                .foregroundStyle(.secondary)
            
            GroupBox("Appearance") {
                Toggle(isOn: .constant(true)) { Text("Use dark mode") }
            }
            GroupBox("Notifications") {
                Toggle(isOn: .constant(false)) { Text("Enable notifications") }
            }
            
            Spacer()
            
            Button(action: goBack) {
                Text("Back")
            }
        }
        .padding(24)
        .toolbar(.hidden, for: .navigationBar)
    }
}

#Preview {
    Task4()
}
