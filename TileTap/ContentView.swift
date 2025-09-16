//
//  ContentView.swift
//  TileTap
//
//  Created by Le Deng on 9/15/25.
//

import SwiftUI

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let r, g, b: UInt64
        switch hex.count {
        case 6: // RGB (24-bit)
            (r, g, b) = ((int >> 16) & 0xFF, (int >> 8) & 0xFF, int & 0xFF)
        default:
            (r, g, b) = (0, 0, 0)
        }

        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: 1
        )
    }
}

struct ContentView: View {
    @State private var squares: [Int?] = Array(repeating: nil, count: 9)
    @State private var gameStarted = false
    @State private var completedSquares: [Bool] = Array(repeating: false, count: 9)
    @State private var nextExpectedNumber = 1
    @State private var wrongTapSquare: Int? = nil
    @State private var showOrangeFlash = false

    var body: some View {
        ZStack {
            // Background flash overlay
            if showOrangeFlash {
                Color(hex: "a2d2ff").opacity(0.8)
                    .ignoresSafeArea()
                    .animation(.easeInOut(duration: 0.2), value: showOrangeFlash)
            }

            VStack {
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
                            .animation(.easeInOut(duration: 0.3), value: wrongTapSquare)
                            .onTapGesture {
                                tapSquare(at: index)
                            }
                    }
                }
                .padding()
                }

                Spacer()

                Button("Start Game") {
                    startGame()
                }
                .padding()
                .background(Color.green)
                .foregroundColor(.white)
                .cornerRadius(8)
                .font(.title2)
                .padding(.bottom, 50)
            }
            .padding()
    }
    }

    private func startGame() {
        squares = Array(repeating: nil, count: 9)
        completedSquares = Array(repeating: false, count: 9)
        nextExpectedNumber = 1
        wrongTapSquare = nil
        showOrangeFlash = false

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

            // Check if sequence is complete
            if nextExpectedNumber > 5 {
                // Flash green background
                showOrangeFlash = true

                // Hide flash and start new round
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                    showOrangeFlash = false
                    startGame()
                }
            }
        } else {
            wrongTapSquare = index
            withAnimation(.easeInOut(duration: 0.15)) {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
                    wrongTapSquare = nil
                }
            }
        }
    }

    private func getSquareColor(for index: Int) -> Color {
        if wrongTapSquare == index {
            return Color.red
        } else if completedSquares[index] {
            return Color(hex: "2a9d8f")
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
