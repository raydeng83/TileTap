# TileTap Game - Current State

## Project Overview
TileTap is an iOS SwiftUI game where players must tap numbered tiles in sequential order within a time limit.

## Current Features

### Core Gameplay
- **Three Difficulty Modes**:
  - **Easy**: 2x2 grid (4 squares) with numbers 1-4
  - **Medium**: 3x3 grid (9 squares) with numbers 1-6
  - **Hard**: 4x4 grid (16 squares) with numbers 1-9
- **Random Number Generation**: Each round places numbers randomly on the grid
- **Sequential Tapping**: Players must tap numbers in order (1→2→3→4...)
- **Automatic Progression**: After completing a sequence, new round starts automatically

### Countdown Timer System
- **Difficulty-Based Timer**:
  - Easy: 3 seconds
  - Medium: 5 seconds
  - Hard: 7 seconds
- **Real-time Display**: Timer shown during gameplay
- **Game Freeze**: When timer reaches zero, screen becomes unresponsive
- **Auto Reset**: Timer restarts with each new round
- **Visual Indicator**: Timer text turns red when ≤1 second remaining

### Visual Feedback
- **Square Colors**:
  - Gray (#gray.opacity(0.3)): Empty squares
  - Blue (#blue): Active numbered squares
  - Teal (#2a9d8f): Successfully tapped squares
  - Red (#red): Wrong tap flash (0.15s duration)

- **Background Flash**: Light blue (#a2d2ff) flash covers entire screen when round completes

### UI Layout
- **Title**: "TileTap Game" at top
- **Timer Display**: Shows countdown during active gameplay
- **Difficulty Selector**: Segmented picker with Easy/Medium/Hard options
- **Game Grid**: Responsive grid layout (2x2, 3x3, or 4x4) with 80x80 squares
- **Start/Restart Button**: Green button at bottom (changes text based on game state)

### Animation & Timing
- **Wrong Tap**: Quick red flash (0.15s)
- **Round Completion**: Background flash (0.3s) → auto-start new round
- **Color Transitions**: Smooth animations for all color changes

## Technical Implementation

### State Management
```swift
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
```

### Difficulty System
```swift
enum DifficultyMode: String, CaseIterable {
    case easy = "Easy"
    case medium = "Medium"
    case hard = "Hard"

    var gridSize: Int { /* 2, 3, or 4 */ }
    var totalSquares: Int { /* 4, 9, or 16 */ }
    var maxNumber: Int { /* 4, 6, or 9 */ }
    var countdownTime: Double { /* 3.0, 5.0, or 7.0 */ }
}
```

### Color System
- Custom Color extension supports hex colors
- Background flash: #a2d2ff
- Completed squares: #2a9d8f
- Active squares: Blue
- Wrong tap: Red flash

### Game Flow
1. Select difficulty mode (Easy/Medium/Hard)
2. Click "Start Game" → Generate random numbered squares + start countdown
3. Tap sequence in numerical order within time limit
4. Wrong taps flash red briefly
5. Correct taps turn squares teal
6. Complete sequence → blue background flash → auto-start new round
7. If timer expires → game freezes, must click "Restart Game"

## File Structure
- `ContentView.swift`: Main game implementation
- `TileTapApp.swift`: App entry point
- Standard iOS project structure with Tests

## Git Repository
- Repository: https://github.com/raydeng83/TileTap.git
- Initial commit includes full game functionality
- All changes tracked in git

## Recent Changes
- **Added countdown timer system** with difficulty-based durations (3/5/7 seconds)
- **Added three difficulty modes** with different grid sizes and number ranges
- **Fixed index out of range errors** with proper array bounds checking
- **Added responsive grid layout** using LazyVGrid for different grid sizes
- **Added game freeze functionality** when timer expires
- Background flash color changed from orange to light blue (#a2d2ff)
- Start button moved to bottom of screen and changes to "Restart Game" when frozen
- Completed square color changed to custom teal (#2a9d8f)
- Red flash timing reduced to 0.15s for quicker feedback
- Removed "GO" text feature in favor of background flash

## Next Possible Enhancements
- Score tracking system
- Best time records for each difficulty
- Sound effects for taps and round completion
- Haptic feedback for interactions
- Leaderboard functionality
- Custom color themes
- Progressive difficulty (speed increases over time)
- Achievement system