# Sonic AI - Project Structure

A voice recording app with AI-powered transcription and emotion analysis built with Flutter using Clean Architecture.

## 📁 Project Structure

```
lib/
├── core/                           # Core utilities and configurations
│   ├── constants/
│   │   └── app_constants.dart     # App-wide constants
│   ├── di/
│   │   ├── injection.dart         # Dependency injection setup
│   │   └── injection.config.dart  # Generated DI code
│   ├── error/
│   │   └── failures.dart          # Error handling classes
│   ├── router/
│   │   └── app_router.dart        # GoRouter configuration
│   ├── theme/
│   │   ├── app_colors.dart        # Color palette
│   │   └── app_theme.dart         # Theme configuration
│   ├── usecases/
│   │   └── usecase.dart           # Base usecase class
│   └── utils/
│       └── extensions.dart        # Dart extensions
│
├── data/                          # Data layer
│   ├── datasources/
│   │   └── local_data_source.dart # Local storage implementation
│   ├── models/
│   │   └── recording_model.dart   # Data models
│   └── repositories/
│       └── app_repository_impl.dart # Repository implementations
│
├── domain/                        # Domain layer
│   ├── entities/
│   │   └── recording.dart         # Business entities
│   ├── repositories/
│   │   └── app_repository.dart    # Repository interfaces
│   └── usecases/
│       ├── check_onboarding_status.dart
│       └── complete_onboarding.dart
│
├── presentation/                  # Presentation layer
│   ├── screens/
│   │   ├── splash/
│   │   │   └── splash_screen.dart
│   │   ├── onboarding/
│   │   │   └── onboarding_screen.dart
│   │   ├── permission/
│   │   │   └── permission_screen.dart
│   │   ├── home/
│   │   │   └── home_screen.dart
│   │   ├── recording/
│   │   │   └── recording_screen.dart
│   │   └── history/
│   │       └── history_screen.dart
│   └── widgets/
│       ├── common/
│       │   └── primary_button.dart
│       └── waveform/
│           └── waveform_widget.dart
│
└── main.dart                      # App entry point
```

## 🏗️ Architecture

This project follows **Clean Architecture** principles:

### Layers

1. **Presentation Layer** (`presentation/`)
   - UI components (screens, widgets)
   - State management (BLoC/Cubit - can be added)
   - User interaction handling

2. **Domain Layer** (`domain/`)
   - Business logic
   - Entities (business models)
   - Repository interfaces
   - Use cases

3. **Data Layer** (`data/`)
   - Repository implementations
   - Data sources (local, remote)
   - Data models
   - API clients

4. **Core Layer** (`core/`)
   - Shared utilities
   - Constants
   - Theme
   - Dependency injection
   - Error handling

## 📦 Key Dependencies

- **State Management & Navigation**
  - `flutter_bloc`: ^8.1.3
  - `go_router`: ^14.0.0

- **Dependency Injection**
  - `get_it`: ^7.6.4
  - `injectable`: ^2.3.2

- **Functional Programming**
  - `dartz`: ^0.10.1
  - `equatable`: ^2.0.5

- **UI & Animations**
  - `flutter_svg`: ^2.0.9
  - `smooth_page_indicator`: ^1.1.0
  - `shimmer`: ^3.0.0

- **Permissions**
  - `permission_handler`: ^11.1.0

- **Local Storage**
  - `shared_preferences`: ^2.2.2

## 🎨 Design System

### Colors
- **Primary**: `#4913EC` (Purple)
- **Background Dark**: `#151022`
- **Surface Dark**: `#1F1B29`
- **Accent Colors**: Cyan, Purple, Emerald, Orange

### Theme
- Dark mode by default
- Material 3 design
- Custom theme defined in `app_theme.dart`

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.6.0 or higher)
- Dart SDK
- Android Studio / VS Code
- iOS: Xcode (for iOS development)

### Installation

1. Clone the repository
```bash
git clone <repository-url>
cd records_app
```

2. Install dependencies
```bash
flutter pub get
```

3. Generate dependency injection code
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

4. Run the app
```bash
flutter run
```

## 🔧 Build Runner

When you add new injectable classes, run:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

Or use watch mode during development:
```bash
flutter pub run build_runner watch
```

## 📱 Screens

1. **Splash Screen** - App loading with animated logo
2. **Onboarding** - 3-page introduction to app features
3. **Permission** - Microphone permission request
4. **Home** - Main recording interface
5. **Recording** - Active recording with real-time waveform
6. **History** - List of past recordings with filters

## 🧪 Testing

```bash
# Run all tests
flutter test

# Run tests with coverage
flutter test --coverage
```

## 🔐 Permissions

### Android
Add to `AndroidManifest.xml`:
```xml
<uses-permission android:name="android.permission.RECORD_AUDIO" />
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" />
```

### iOS
Add to `Info.plist`:
```xml
<key>NSMicrophoneUsageDescription</key>
<string>This app needs access to the microphone to record audio.</string>
```

## 📝 Code Style

- Follow [Effective Dart](https://dart.dev/guides/language/effective-dart) guidelines
- Use `flutter analyze` to check for issues
- Format code with `flutter format .`

## 🤝 Contributing

1. Create a feature branch
2. Make your changes
3. Run tests and analyze
4. Submit a pull request

## 📄 License

This project is licensed under the MIT License.
