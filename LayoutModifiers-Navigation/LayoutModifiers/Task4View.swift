//
//  Task4View.swift
//  LayoutModifiers-Navigation
//
//  Created by Bartosz Strzecha on 11/08/2025.
//

import SwiftUI

struct Task4View: View {
    var body: some View {
        VStack {
            ZStack {
                Circle()
                    .fill(Color.blue)
                    .frame( width: 100, height: 100)
                    .offset(x: -40, y: -40)
                
                Rectangle()
                    .fill(Color.red)
                    .frame(width: 150, height: 80)
                    .offset(x: 40, y: 150)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .ignoresSafeArea()
    }
}

#Preview {
    Task4View()
}
