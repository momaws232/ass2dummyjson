# DummyJSON Auth App

A modern Flutter application that demonstrates authentication using the DummyJSON API.

## Features

- ✅ User login with JWT token authentication
- 👤 User profile display
- 🔄 Token refresh mechanism
- 💾 Secure token storage
- 🎨 Premium UI with gradient designs
- 📱 Responsive layout

## Getting Started

### Prerequisites

- Flutter SDK (3.0.0 or higher)
- Dart SDK

### Installation

1. Navigate to the project directory:
```bash
cd sassdummy
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
# For web (Chrome)
flutter run -d chrome

# For Windows
flutter run -d windows

# For Android
flutter run -d <device-id>
```

## Demo Credentials

You can use any user from https://dummyjson.com/users

**Example:**
- Username: `emilys`
- Password: `emilyspass`

## API Documentation

This app uses the DummyJSON authentication API:
- Documentation: https://dummyjson.com/docs/auth

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   └── user_model.dart      # User data model
├── services/
│   ├── auth_service.dart    # API service
│   └── storage_service.dart # Token storage
├── providers/
│   └── auth_provider.dart   # State management
├── screens/
│   ├── splash_screen.dart   # Launch screen
│   ├── login_screen.dart    # Login UI
│   └── home_screen.dart     # User profile
└── widgets/
    ├── custom_button.dart   # Reusable button
    └── custom_text_field.dart # Reusable input
```

## Technologies Used

- **Flutter** - UI framework
- **Provider** - State management
- **HTTP** - API requests
- **SharedPreferences** - Local storage
- **Google Fonts** - Typography

## License

MIT License
