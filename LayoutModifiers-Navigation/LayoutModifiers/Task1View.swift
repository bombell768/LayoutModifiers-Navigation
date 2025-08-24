//
//  Task1View.swift
//  LayoutModifiers-Navigation
//
//  Created by Bartosz Strzecha on 11/08/2025.
//

import SwiftUI

struct Task1View: View {
    var body: some View {
        Text("SwiftUI Layout Modifiers")
            .padding(16)
//            .padding([.bottom, .trailing], 40)
//            .padding(.top, 100)
            .background(Color.teal)
    }
}

#Preview {
    Task1View()
}
