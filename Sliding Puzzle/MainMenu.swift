//
//  MainMenu.swift
//  Sliding Puzzle
//
//  Created by Aiden Baker on 1/20/26.
//

import SwiftUI

struct MainMenu: View {
    @State private var showingInstructions = false

    var body: some View {
        NavigationStack {
            ZStack {
                VStack(spacing: 30) {
                    Spacer()
                    VStack(spacing: 8) {
                        Text("🧩")
                            .font(.system(size: 80))
                        Text("Sliding Puzzle")
                            .font(.system(size: 40, weight: .heavy))
                            .foregroundColor(.primary)
                    }
                    // Main Action Button
                    NavigationLink(destination: ContentView()) {
                        HStack {
                            Image(systemName: "play.fill")
                            Text("Start Game")
                        }
                        .font(.title2.bold())
                        .frame(maxWidth: 280)
                        .padding(.vertical, 18)
                        .background(
                            Capsule()
                                .fill(Color.blue)
                        )
                        .foregroundColor(.white)
                    }

                    // Secondary Button
                    Button {
                        showingInstructions.toggle()
                    } label: {
                        Text("How to Play")
                            .font(.title3.bold())
                            .frame(maxWidth: 280)
                            .padding(.vertical, 16)
                            .background(
                                Capsule()
                                    .fill(Color.white)
                            )
                    }

                    Spacer()
                }
                .padding()
            }
            .sheet(isPresented: $showingInstructions) {
                InstructionSheet(isPresented: $showingInstructions)
                    .presentationDetents([.medium])
                    .presentationDragIndicator(.visible)
            }
        }
        .preferredColorScheme(.dark)
    }
}

// Separate view for the instructions to keep things clean
struct InstructionSheet: View {
    @Binding var isPresented: Bool
    
    var body: some View {
        VStack(spacing: 25) {
            Text("How to Play")
                .font(.system(.title, design: .rounded)).bold()
            
            Text("Slide the tiles to rearrange them in the correct order. Use the empty space to move tiles around. Try to solve the puzzle in as few moves as possible!")
                .font(.body)
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
                .padding(.horizontal)

            Button {
                isPresented = false
            } label: {
                Text("Got it!")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Capsule().fill(Color.blue))
            }
            .padding(.top)
        }
        .padding(30)
    }
}

#Preview {
    MainMenu()
}
