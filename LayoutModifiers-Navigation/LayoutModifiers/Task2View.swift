//
//  Task2View.swift
//  LayoutModifiers-Navigation
//
//  Created by Bartosz Strzecha on 11/08/2025.
//

import SwiftUI

struct Task2View: View {
    var body: some View {
        ZStack(alignment: .topTrailing) {
        Rectangle()
            .fill(Color.red)
            .frame(width: 150, height: 100)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
            
        Rectangle()
            .foregroundStyle(Color.blue)
            .frame(width: 150, height: 100)
        }

    }
}

#Preview {
    Task2View()
}
