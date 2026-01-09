//
//  ContentView.swift
//  Sliding Puzzle
//
//  Created by Aiden Baker on 1/9/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        let columns = Array(repeating: GridItem(.flexible()), count: 3)
        LazyVGrid(columns: columns, spacing: 5) {
            ForEach(0..<8) { index in
                ZStack {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.blue)
                        .frame(height: 120)
                    Text("\(index + 1)")
                        .foregroundStyle(.white)
                        .font(.headline)
                }
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
