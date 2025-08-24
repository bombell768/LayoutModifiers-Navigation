//
//  Task6View.swift
//  LayoutModifiers-Navigation
//
//  Created by Bartosz Strzecha on 11/08/2025.
//

import SwiftUI

struct Task6View: View {
    @State private var isEnabled = true
    
    var body: some View {
        VStack {
            Button("Tap me") {
                
            }
            .myButtonStyle(isEnabled: isEnabled)
            .disabled(!isEnabled)
            
            
            Toggle("Enable Button", isOn: $isEnabled)
                .padding()

        }
        .padding()
    }
}

#Preview {
    Task6View()
}

struct MyButtonStyle: ViewModifier {
    var isEnabled: Bool
    
    func body(content: Content) -> some View {
        content
            .font(.headline)
            .foregroundColor(.white)
            .padding(.horizontal, 20)
            .padding(.vertical, 12)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(isEnabled ? Color.indigo : Color.gray.opacity(0.8))
            )
            .opacity(isEnabled ? 1.0 : 0.8)
    }
}

extension View {
    func myButtonStyle(isEnabled: Bool) -> some View {
        modifier(MyButtonStyle(isEnabled: isEnabled))
    }
}
