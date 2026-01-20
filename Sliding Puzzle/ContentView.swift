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
                        // Empty space - just a clear rectangle
                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color.clear)
                            .frame(height: 120)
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
        let isAdjacent = (rowDifference == 0 && colDifference == 1) ||
                         (rowDifference == 1 && colDifference == 0)
        
        if isAdjacent {
            // Swap the tapped tile with the empty space to simulate moving the tile.
            tiles.swapAt(index, emptyIndex)
        }
    }
}

#Preview {
    ContentView()
}
