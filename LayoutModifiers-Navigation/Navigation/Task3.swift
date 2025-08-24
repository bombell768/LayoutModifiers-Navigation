//
//  Task3.swift
//  LayoutModifiers-Navigation
//
//  Created by Bartosz Strzecha on 24/08/2025.
//

import SwiftUI

struct Fruit: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let description: String
    let season: String
    let tips: String
}


struct Task3: View {
    private let fruits = [
        Fruit(
            name: "Apple",
            description: "A crisp pome fruit, often red or green, great for pies and snacks.",
            season: "Late summer to fall",
            tips: "Keep in a cool place; great with cinnamon."
        ),
        Fruit(
            name: "Banana",
            description: "A sweet tropical fruit rich in potassium, perfect for smoothies.",
            season: "Year-round",
            tips: "Ripen faster in a paper bag; freeze for baking."
        ),
        Fruit(
            name: "Cherry",
            description: "A small stone fruit, tart to sweet, loved in desserts and jams.",
            season: "Late spring to early summer",
            tips: "Store unwashed, remove pits before cooking."
        )
    ]
    
    var body: some View {
        NavigationStack {
            List(fruits) { fruit in
                NavigationLink(fruit.name, value: fruit)
            }
            .navigationTitle("Fruits")
            .navigationDestination(for: Fruit.self) { fruit in
                FruitDetailView(fruit: fruit)
            }
        }
    }
}

struct FruitDetailView: View {
    let fruit: Fruit
    @State private var showingSheet = false
    
    var body: some View {
        VStack(spacing: 16) {
            Text(fruit.name)
                .font(.largeTitle)
                .fontWeight(.semibold)
            
            Text(fruit.description)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            Button("More info") {
                showingSheet = true
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
        .navigationTitle(fruit.name)
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showingSheet) {
            AdditionalInfoSheet(fruit: fruit)
                .presentationDetents([.medium, .large])
        }
    }
}

struct AdditionalInfoSheet: View {
    let fruit: Fruit
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("More about \(fruit.name)")
                .font(.title2)
                .fontWeight(.semibold)
            
            GroupBox {
                VStack(alignment: .leading, spacing: 8) {
                    Label("Season", systemImage: "calendar")
                    Text(fruit.season)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
            
            GroupBox {
                VStack(alignment: .leading, spacing: 8) {
                    Label("Tips", systemImage: "lightbulb")
                    Text(fruit.tips)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
            
            Spacer()
        }
        .padding()
    }
}

#Preview {
    Task3()
}
