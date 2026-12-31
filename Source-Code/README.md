# GasGuard (`Source-Code/`)

The **GasGuard** Flutter application lives here. Run all `flutter` commands from this folder.

```powershell
cd Source-Code
flutter pub get
flutter run -d chrome --web-port=8080
flutter run            # Android device / emulator
flutter build apk --release
```

## Project Structure

```text
lib/
├── main.dart                     # Application entry point
├── app.dart                      # Root MaterialApp, theme, and routing
├── core/
│   ├── constants/
│   │   └── app_constants.dart    # Shared app metadata, spacing, and radii
│   └── errors/                   # Error and exception types
├── models/                       # Domain data models
├── providers/                    # State management
├── routes/
│   └── app_routes.dart           # Named routes and route registry
├── screens/
│   └── home_screen.dart          # Initial GasGuard home shell
├── services/                     # Local storage, sensors, and alerts
├── theme/
│   └── app_theme.dart            # Material 3 light & dark themes
├── utils/                        # Formatters, validators, and helpers
└── widgets/                      # Reusable UI components
```
