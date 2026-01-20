//
//  MainMenu.swift
//  Sliding Puzzle
//
//  Created by Aiden Baker on 1/20/26.
//

import SwiftUI

struct MainMenu: View {
    @State private var showingInstructions = false
    @State private var showGame = false

    var body: some View {
        NavigationStack {
            VStack {
                Text("Sliding Puzzle")
                    .font(.largeTitle)
                    .padding()

                Spacer()

                NavigationLink("Start Game", destination: ContentView())
                    .font(.title2)
                    .padding()
                    .buttonStyle(.borderedProminent)

                Button("How to Play") {
                    showingInstructions.toggle()
                }
                .font(.title2)
                .padding()
                .buttonStyle(.bordered)

                Spacer()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(.systemBackground))
            .sheet(isPresented: $showingInstructions) {
                VStack(spacing: 20) {
                    Text("How to Play")
                        .font(.title)
                        .bold()
                    Text("Slide the tiles to rearrange them in the correct order. Use the empty space to move tiles around. Try to solve the puzzle in as few moves as possible!")
                        .multilineTextAlignment(.center)
                        .padding()
                    Button("Got it!") {
                        showingInstructions = false
                    }
                    .font(.title2)
                    .padding()
                    .buttonStyle(.borderedProminent)
                }
                .padding()
            }
        }
    }
}

#Preview {
    NavigationStack {
        MainMenu()
    }
}
