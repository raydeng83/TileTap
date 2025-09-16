//
//  ContentView.swift
//  TileTap
//
//  Created by Le Deng on 9/15/25.
//

import SwiftUI

enum DifficultyMode: String, CaseIterable {
    case easy = "Easy"
    case medium = "Medium"
    case hard = "Hard"

    var gridSize: Int {
        switch self {
        case .easy: return 2
        case .medium: return 3
        case .hard: return 4
        }
    }

    var totalSquares: Int {
        return gridSize * gridSize
    }

    var maxNumber: Int {
        switch self {
        case .easy: return 4
        case .medium: return 6
        case .hard: return 9
        }
    }

    var countdownTime: Double {
        switch self {
        case .easy: return 3.0
        case .medium: return 5.0
        case .hard: return 7.0
        }
    }
}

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
    @State private var difficulty: DifficultyMode = .medium
    @State private var squares: [Int?] = Array(repeating: nil, count: 9)
    @State private var gameStarted = false
    @State private var completedSquares: [Bool] = Array(repeating: false, count: 9)
    @State private var nextExpectedNumber = 1
    @State private var wrongTapSquare: Int? = nil
    @State private var showOrangeFlash = false
    @State private var timeRemaining: Double = 5.0
    @State private var timer: Timer? = nil
    @State private var isGameFrozen = false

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

                    if gameStarted {
                        Text("Time: \(Int(timeRemaining))")
                            .font(.title)
                            .fontWeight(.semibold)
                            .foregroundColor(timeRemaining <= 1.0 ? .red : .primary)
                    }

                    // Difficulty selector
                    Picker("Difficulty", selection: $difficulty) {
                        ForEach(DifficultyMode.allCases, id: \.self) { mode in
                            Text(mode.rawValue).tag(mode)
                        }
                    }
                    .pickerStyle(SegmentedPickerStyle())
                    .padding(.horizontal)
                    .onChange(of: difficulty) { _ in
                        resizeArraysForDifficulty()
                    }

                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: difficulty.gridSize), spacing: 10) {
                    ForEach(0..<difficulty.totalSquares, id: \.self) { index in
                        Rectangle()
                            .fill(getSquareColor(for: index))
                            .frame(width: 80, height: 80)
                            .overlay(
                                Text(index < squares.count && squares[index] != nil ? "\(squares[index]!)" : "")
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

                Button(isGameFrozen ? "Restart Game" : "Start Game") {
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
            .onAppear {
                resizeArraysForDifficulty()
            }
    }
    }

    private func resizeArraysForDifficulty() {
        stopTimer()
        squares = Array(repeating: nil, count: difficulty.totalSquares)
        completedSquares = Array(repeating: false, count: difficulty.totalSquares)
        nextExpectedNumber = 1
        wrongTapSquare = nil
        showOrangeFlash = false
        isGameFrozen = false
        gameStarted = false
        timeRemaining = difficulty.countdownTime
    }

    private func startGame() {
        squares = Array(repeating: nil, count: difficulty.totalSquares)
        completedSquares = Array(repeating: false, count: difficulty.totalSquares)
        nextExpectedNumber = 1
        wrongTapSquare = nil
        showOrangeFlash = false
        isGameFrozen = false

        stopTimer()
        timeRemaining = difficulty.countdownTime
        startTimer()

        let randomIndices = Array(0..<difficulty.totalSquares).shuffled().prefix(difficulty.maxNumber)
        let numbers = Array(1...difficulty.maxNumber)

        for (i, index) in randomIndices.enumerated() {
            squares[index] = numbers[i]
        }

        gameStarted = true
    }

    private func tapSquare(at index: Int) {
        guard !isGameFrozen, index < squares.count && index < completedSquares.count,
              let number = squares[index], !completedSquares[index] else { return }

        if number == nextExpectedNumber {
            completedSquares[index] = true
            nextExpectedNumber += 1

            // Check if sequence is complete
            if nextExpectedNumber > difficulty.maxNumber {
                // Stop current timer
                stopTimer()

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
        guard index < squares.count && index < completedSquares.count else {
            return Color.gray.opacity(0.3)
        }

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

    private func startTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { _ in
            if timeRemaining > 0 {
                timeRemaining -= 0.1
            } else {
                freezeGame()
            }
        }
    }

    private func stopTimer() {
        timer?.invalidate()
        timer = nil
    }

    private func freezeGame() {
        stopTimer()
        isGameFrozen = true
        timeRemaining = 0
    }
}

#Preview {
    ContentView()
}
