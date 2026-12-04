# NTC Budget Tracker

A Flutter application for tracking personal or shared expenses and budgets.

## Features

- Track income and expenses
- Set and monitor budgets
- View spending summaries and trends
- Cross-platform: Android, iOS, Windows, macOS, Linux, and Web

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (3.14.0 or later)
- A code editor such as [VS Code](https://code.visualstudio.com/) or [Android Studio](https://developer.android.com/studio)

### Run the app

1. Clone the repository:

   ```bash
   git clone https://github.com/425006870/NTC-Budget-Tracker.git
   cd NTC-Budget-Tracker
   ```

2. Fetch dependencies:

   ```bash
   flutter pub get
   ```

3. Run on your device or emulator:

   ```bash
   flutter run
   ```

### Build for release

```bash
flutter build apk          # Android
flutter build ios          # iOS (macOS required)
flutter build windows      # Windows
flutter build web          # Web
```

## Project Structure

| Folder | Description |
|--------|-------------|
| `lib/` | Dart source code for the Flutter app |
| `android/` | Android-specific project files |
| `ios/` | iOS-specific project files |
| `windows/` | Windows-specific project files |
| `macos/` | macOS-specific project files |
| `linux/` | Linux-specific project files |
| `web/` | Web-specific assets |
| `build/` | Generated build output (ignored by git) |

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/your-feature`)
3. Commit your changes (`git commit -m "Add your feature"`)
4. Push to the branch (`git push origin feature/your-feature`)
5. Open a Pull Request
