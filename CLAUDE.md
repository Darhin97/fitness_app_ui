# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Development Commands

### Running the App
```bash
flutter run                    # Run app on connected device/emulator
flutter run -d macos          # Run on macOS
flutter run -d chrome         # Run in Chrome browser
```

### Building
```bash
flutter build apk             # Build Android APK
flutter build ios             # Build iOS app
flutter build macos           # Build macOS app
flutter build web             # Build web app
```

### Testing and Analysis
```bash
flutter test                  # Run all tests
flutter test test/widget_test.dart  # Run specific test file
flutter analyze              # Run static analysis
```

### Dependencies
```bash
flutter pub get              # Install dependencies
flutter pub upgrade          # Upgrade dependencies
flutter pub outdated         # Check for outdated packages
```

### Code Generation (if needed in future)
```bash
flutter pub run build_runner build  # Generate code
flutter pub run build_runner watch  # Watch and generate
```

## Architecture Overview

### Project Structure
The app follows a feature-based architecture with separation of concerns:

- `lib/app/` - Application-level configuration
  - `app.dart` - Main app widget
  - `app_router.dart` - GoRouter navigation setup with StatefulShellRoute
  - `design/` - Theme and design tokens
    - `design_tokens.dart` - Centralized design constants (DT class with spacing, colors, radii)
    - `theme.dart` - Material theme configuration

- `lib/features/` - Feature modules organized by domain
  - Each feature has its own directory (home, session, profile)
  - Features follow presentation layer structure (currently only presentation implemented)
  - Ready for expansion to include domain/data layers as app grows

- `lib/shared/` - Shared/reusable code
  - `widgets/` - Common widgets (e.g., `nav/bottom_nav.dart`)
  - `utils/` - Utility functions

- `lib/core/` - Core functionality (currently empty, reserved for future use)

### Navigation
Uses **GoRouter** with StatefulShellRoute for bottom navigation:
- Three main routes: `/home`, `/session`, `/profile`
- Routes defined via `AppRoute` enum
- `BottomNavScaffold` wraps the shell with custom bottom navigation
- `NoTransitionPage` used for instant tab switching
- Each tab maintains its own navigation state via `StatefulShellBranch`

### State Management
- **flutter_bloc** is included in dependencies for state management
- Not yet implemented in current features
- When implementing features, use BLoC pattern

### Local Storage
- **Hive** initialized in `main.dart`
- Default box named `app_box` opened at startup
- Use Hive for local data persistence

### Design System
All design tokens centralized in `DT` class:
- Spacing scale: s1 (4px) through s8 (32px)
- Colors: bg, text, bottomNavBg, card colors (Yellow, Blue), pill colors (Green, Orange)
- Border radii: rCard (20px)
- Theme uses Material 3 with custom color scheme seeded from `DT.cardBlue`

### Key Dependencies
- `go_router` (v14.2.4) - Declarative routing
- `flutter_bloc` (v9.0.0) - State management
- `hive` & `hive_flutter` - Local NoSQL database
- `rive` (v0.13.14) - Vector animations
- `intl` (v0.19.0) - Internationalization

### Assets
Two asset directories configured in pubspec.yaml:
- `assets/mock/` - Mock data files
- `assets/images/` - Image assets
