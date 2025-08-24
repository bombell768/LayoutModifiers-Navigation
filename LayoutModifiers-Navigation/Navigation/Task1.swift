//
//  Task1.swift
//  LayoutModifiers-Navigation
//
//  Created by Bartosz Strzecha on 11/08/2025.
//

import SwiftUI

struct Task1: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Text("Welcome")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                NavigationLink("Go to Second View") {
                    SecondView()
                }
                .buttonStyle(.borderedProminent)
                    
            }
        }
    }
}

struct SecondView: View {
    var body: some View {
        Text("Hello, SwiftUI Navigation!")
    }
}

#Preview {
    Task1()
}
