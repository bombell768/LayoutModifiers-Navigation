//
//  Task3View.swift
//  LayoutModifiers-Navigation
//
//  Created by Bartosz Strzecha on 11/08/2025.
//

import SwiftUI

struct Task3View: View {
    var body: some View {
        HStack(alignment: .center, spacing: 12) {
            Text("Item 1")
                .font(.largeTitle)
            Text("Item 2")
                .font(.caption)
            Text("Item 3")
        }
        .padding()
        .background(Color.gray)
        
    }
}

#Preview {
    Task3View()
}
