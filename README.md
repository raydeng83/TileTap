# TileTap 🎯

A fun and engaging iOS game built with SwiftUI where players must tap numbered tiles in sequential order.

## 🎮 How to Play

1. **Start the Game**: Tap the "Start Game" button at the bottom
2. **Observe**: 5 random squares will display numbers 1-5 on a 3x3 grid
3. **Tap in Order**: Touch the numbered squares in sequence: 1 → 2 → 3 → 4 → 5
4. **Visual Feedback**:
   - ✅ Correct taps turn squares teal
   - ❌ Wrong taps flash red briefly
   - 🎉 Completing a sequence flashes the screen blue
5. **Continuous Play**: New rounds start automatically after completion

## ✨ Features

- **Sequential Gameplay**: Must tap numbers in correct order (1-5)
- **Visual Feedback**: Real-time color changes for user actions
- **Auto-progression**: Seamless transition between rounds
- **Responsive Design**: Clean SwiftUI interface
- **Error Handling**: Clear feedback for incorrect moves

## 🎨 Design

- **Minimalist UI**: Clean, focused game interface
- **Color Coded**:
  - Gray: Empty squares
  - Blue: Active numbered squares
  - Teal (#2a9d8f): Successfully tapped squares
  - Red: Wrong tap flash
  - Light Blue (#a2d2ff): Round completion flash

## 🛠️ Technical Details

- **Platform**: iOS (SwiftUI)
- **Language**: Swift
- **Architecture**: State-driven UI with `@State` property wrappers
- **Animations**: Smooth transitions and feedback animations
- **Custom Colors**: Hex color support with extension

## 🚀 Getting Started

### Prerequisites
- Xcode 14.0+
- iOS 15.0+

### Installation
1. Clone the repository:
   ```bash
   git clone https://github.com/raydeng83/TileTap.git
   ```
2. Open `TileTap.xcodeproj` in Xcode
3. Select your target device or simulator
4. Build and run (⌘R)

### Running on Device
- For testing on physical devices, you'll need an Apple Developer account
- The app can be tested on iOS Simulator without any additional setup

## 📱 Screenshots

*Game in action with numbered tiles and visual feedback*

## 🎯 Game Mechanics

- **Random Generation**: Each round places numbers 1-5 in random positions
- **Sequence Validation**: Players must follow the exact numerical order
- **Immediate Feedback**: Wrong taps are instantly indicated
- **Progressive Difficulty**: Continuous rounds with different layouts

## 🔄 Game Flow

```
Start Game → Random Layout → Tap Sequence → Completion Flash → New Round
     ↑                                                              ↓
     └──────────────────── Continuous Loop ────────────────────────┘
```

## 🎨 Color Palette

| Element | Color | Hex Code |
|---------|-------|----------|
| Completed Squares | Teal | `#2a9d8f` |
| Background Flash | Light Blue | `#a2d2ff` |
| Active Squares | Blue | Default |
| Wrong Tap | Red | Default |

## 🤝 Contributing

Feel free to contribute to this project! Whether it's:
- 🐛 Bug fixes
- ✨ New features
- 📝 Documentation improvements
- 🎨 UI/UX enhancements

## 📄 License

This project is open source. Feel free to use and modify as needed.

## 👨‍💻 Development

Built with ❤️ using SwiftUI and modern iOS development practices.

---

*Enjoy playing TileTap! 🎉*