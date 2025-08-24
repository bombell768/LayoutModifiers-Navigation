//
//  Task5View.swift
//  LayoutModifiers-Navigation
//
//  Created by Bartosz Strzecha on 11/08/2025.
//

import SwiftUI

struct Task5View: View {
    var body: some View {
        VStack(spacing: 150) {
            Text("SwiftUI is amazing!")
                .font(.title.bold())
                .padding(.horizontal, 24)
                .padding(.vertical, 16)
                .background(Color.gray)
                .overlay {
                    Circle()
                        .fill(Color.indigo.opacity(0.25))
                        .frame(width: 200, height: 200)
                }
            
            Text("SwiftUI is amazing!")
                .font(.title.bold())
                .padding(40)
                .background(Rectangle().fill(Color.gray))
                .clipShape(Circle())
                .overlay {
                    Circle()
                        .fill(Color.indigo.opacity(0.25))
                        .frame(width: 200, height: 200)
                }
            
        }
    }
}

#Preview {
    Task5View()
}
