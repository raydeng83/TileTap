//
//  ContentView.swift
//  TileTap
//
//  Created by Le Deng on 9/15/25.
//

import SwiftUI

struct ContentView: View {
    @State private var squares: [Int?] = Array(repeating: nil, count: 9)
    @State private var gameStarted = false
    @State private var completedSquares: [Bool] = Array(repeating: false, count: 9)
    @State private var nextExpectedNumber = 1

    var body: some View {
        VStack(spacing: 20) {
            Text("TileTap Game")
                .font(.largeTitle)
                .fontWeight(.bold)

            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 3), spacing: 10) {
                ForEach(0..<9, id: \.self) { index in
                    Rectangle()
                        .fill(getSquareColor(for: index))
                        .frame(width: 80, height: 80)
                        .overlay(
                            Text(squares[index] != nil ? "\(squares[index]!)" : "")
                                .font(.title)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                        )
                        .cornerRadius(8)
                        .onTapGesture {
                            tapSquare(at: index)
                        }
                }
            }
            .padding()

            Button("Start Game") {
                startGame()
            }
            .padding()
            .background(Color.green)
            .foregroundColor(.white)
            .cornerRadius(8)
            .font(.title2)
        }
        .padding()
    }

    private func startGame() {
        squares = Array(repeating: nil, count: 9)
        completedSquares = Array(repeating: false, count: 9)
        nextExpectedNumber = 1

        let randomIndices = Array(0..<9).shuffled().prefix(5)
        let numbers = Array(1...5)

        for (i, index) in randomIndices.enumerated() {
            squares[index] = numbers[i]
        }

        gameStarted = true
    }

    private func tapSquare(at index: Int) {
        guard let number = squares[index], !completedSquares[index] else { return }

        if number == nextExpectedNumber {
            completedSquares[index] = true
            nextExpectedNumber += 1
        }
    }

    private func getSquareColor(for index: Int) -> Color {
        if completedSquares[index] {
            return Color.green
        } else if squares[index] != nil {
            return Color.blue
        } else {
            return Color.gray.opacity(0.3)
        }
    }
}

#Preview {
    ContentView()
}
