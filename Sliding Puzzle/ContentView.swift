//
//  ContentView.swift
//  Sliding Puzzle
//
//  Created by Aiden Baker on 1/9/26.
//

import SwiftUI

struct ContentView: View {
    // The grid stores numbers 1-8 and 0 for the empty space.
    // This array models the puzzle's tiles in a single-dimensional array,
    // where 0 represents the empty spot that tiles can move into.
    @State private var tiles = [1, 2, 3, 4, 5, 6, 7, 8, 0]
    @State private var showSolvedAlert = false

    // This view shows a 3x3 grid of buttons representing puzzle tiles.
    var body: some View {
        let columns = Array(repeating: GridItem(.flexible()), count: 3)
        LazyVGrid(columns: columns, spacing: 5) {
            ForEach(0..<9) { index in
                ZStack {
                    // The tile number 0 represents the empty space.
                    if tiles[index] != 0 {
                        let tileNumber = tiles[index]
                        let row = (tileNumber - 1) / 3 + 1
                        let col = (tileNumber - 1) % 3 + 1
                        let imageName = "row-\(row)-column-\(col)"
                        Image(imageName)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(height: 120)
                    } else {
                        // When solved, show the final image piece for the empty slot if not have 0
                        if isSolved() {
                            let tileNumber = index + 1 // start number for this position
                            let row = (tileNumber - 1) / 3 + 1
                            let col = (tileNumber - 1) % 3 + 1
                            let imageName = "row-\(row)-column-\(col)"
                            Image(imageName)
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(height: 120)
                        } else {
                            RoundedRectangle(cornerRadius: 8)
                                .fill(Color.clear)
                                .frame(height: 120)
                        }
                    }
                }
                // When the user taps a tile, try to move it if possible by swapping with empty space.
                .onTapGesture {
                    moveTile(at: index)
                }
            }
        }
        .padding()
        .preferredColorScheme(.dark)
        .alert("Congrats!", isPresented: $showSolvedAlert) {
            Button("OK") {
                shuffleSolvable()
            }
        } message: {
            Text("You solved the puzzle. Starting a new one.")
        }
        .onAppear {
            shuffleSolvable()
        }
    }
    // This function attempts to move the tapped tile if it is near to the empty space.
    func moveTile(at index: Int) {
        // Find the index of the empty space (0) in the tiles array.
        let emptyIndex = tiles.firstIndex(of: 0)!

        // Calculate the row and column of the tapped tile in the 3x3 grid.
        let tappedRow = index / 3
        let tappedCol = index % 3

        // Calculate the row and column of the empty space in the 3x3 grid.
        let emptyRow = emptyIndex / 3
        let emptyCol = emptyIndex % 3

        // Determine how far apart the tapped tile and empty space are in rows and columns.
        let rowDifference = abs(tappedRow - emptyRow)
        let colDifference = abs(tappedCol - emptyCol)

        // Check if the tapped tile is directly next to the empty space,
        // which means they share a row or column and are one space apart.
        // The '||' means "or", this whole condition is true if either part is true.
        // Here we check if they are either horizontally or vertically adjacent.
        // The tile is adjacent if:
        // - Same row and 1 column apart, OR
        // - Same column and 1 row apart
        let isAdjacent =
            (rowDifference == 0 && colDifference == 1)
            || (rowDifference == 1 && colDifference == 0)
        if isAdjacent {
            // Swap the tapped tile with the empty space to simulate moving the tile.
            tiles.swapAt(index, emptyIndex)

            if isSolved() {
                showSolvedAlert = true
            }
        }
    }

    // Shuffle tiles until we get a solvable, non-solved configuration.
    func shuffleSolvable() {
        // Keep generating random gens until we find one that is both solvable and not already solved.
        // Start from the current tiles.
        var shuffled = tiles
        repeat {
            // Shuffle a fresh, list of tiles (1-8 plus 0 for the empty space).
            // Using a array here avoids messing up from the solved board state.
            shuffled = [1, 2, 3, 4, 5, 6, 7, 8, 0].shuffled()
        } while !isSolvable(shuffled) || shuffled == [1, 2, 3, 4, 5, 6, 7, 8, 0]  // Reject unsolvable states and also reject the already-solved state to ensure a new puzzle.
        // show the valid, randomized configuration to CV.
        tiles = shuffled
    }

    // 3x3 puzzle = hard, the configuration is solvable if the card count is even.
    func isSolvable(_ tiles: [Int]) -> Bool {
        // Count how many tile pairs are out of order ignoring the empty tile
        // track how many times a larger tile appears before a smaller tile
        var inversions = 0
        // Remove tile 0 because it does not do anything in the solve
        let flat = tiles.filter { $0 != 0 }
        // Compare each tile with all tiles that come after it to count out of order pairs
        for i in 0..<flat.count {
            for j in (i+1)..<flat.count {
                // If an earlier tile has a greater number than a next tile, that's an fail and wont work
                // Each inversion represents a mistake in the tile order
                if flat[i] > flat[j] { inversions += 1 }
            }
        }
        // On a 3x3 grid, a configuration is solvable if the inversion count is even
        // This happens mainly becuase a 3x3 puzzle will not always be solvable if it is not randomized correclty.
        // Returning true here means the shuffled tiles can be solved by legal moves.
        return inversions % 2 == 0
    }

    // Check if the tiles are in solved order.
    func isSolved() -> Bool {
        // Check for exact match with the canonical solved ordering (1 through 8, then 0 for the empty).
        // Using array equality here ensures both content and order are correct.
        tiles == [1, 2, 3, 4, 5, 6, 7, 8, 0]
    }
}

#Preview {
    ContentView()
}
