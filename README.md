# Mobile Mirror Application

A cross-platform mobile application built with Flutter/Dart that enables users to read screens and view app history of other mobile devices where this app is installed and access has been granted.

## 🚀 Features

### Core Functionality
- **Screen Mirroring**: Real-time screen sharing between connected devices
- **App History Tracking**: Monitor and view application usage history
- **Secure Access Control**: Permission-based access system with unique access codes
- **Cross-Platform Support**: Works on both Android and iOS devices
- **Real-time Connection Management**: Active connection monitoring and management
- **Privacy-Focused**: Explicit user consent required for all access

### Key Capabilities
1. **Share Screen**
   - Generate secure 6-digit access codes
   - Real-time screen broadcasting
   - Active connection indicators
   - One-tap sharing control

2. **Request Access**
   - Simple code-based connection
   - Encrypted data transmission
   - Connection status monitoring
   - Easy disconnect functionality

3. **App History**
   - View application usage statistics
   - Track app usage duration
   - Monitor currently active apps
   - Historical usage data

4. **Connection Management**
   - View all active connections
   - Connection type identification (sharing/viewing)
   - Quick disconnect options
   - Connection timestamps

## 🛠️ Technology Stack

### Programming Language
- **Dart 3.0+**: Modern, type-safe language optimized for mobile development
- Null-safety enabled
- Strong typing system
- Async/await support

### Framework
- **Flutter 3.0+**: Google's UI toolkit for cross-platform development
- Material Design 3 (Material You)
- Responsive UI components
- Hot reload for rapid development

### Architecture Pattern
- **Provider**: State management solution
- Service-oriented architecture
- Clean separation of concerns
- Dependency injection

### Key Dependencies

#### UI & State Management
- `provider ^6.0.5`: State management
- `cupertino_icons ^1.0.2`: iOS-style icons

#### Permissions & Device Access
- `permission_handler ^11.0.1`: Runtime permission management
- `device_info_plus ^9.1.0`: Device information access
- `app_usage ^2.0.1`: App usage statistics

#### Screen Capture
- `flutter_screen_recording ^1.1.1`: Screen recording functionality
- `screenshot ^2.1.0`: Screenshot capture

#### Storage & Persistence
- `shared_preferences ^2.2.2`: Local key-value storage
- `path_provider ^2.1.1`: File system path access
- `flutter_secure_storage ^9.0.0`: Encrypted storage

#### Networking
- `http ^1.1.0`: HTTP client
- `web_socket_channel ^2.4.0`: WebSocket communication

#### Security
- `encrypt ^5.0.3`: Data encryption

## 📋 Prerequisites

- Flutter SDK 3.0.0 or higher
- Dart SDK 3.0.0 or higher
- Android Studio / Xcode (for platform-specific builds)
- Android SDK API 21+ (for Android)
- iOS 12.0+ (for iOS)

## 🔧 Installation & Setup

### 1. Clone the Repository
```bash
git clone https://github.com/Harish-Tasks/MOBILE-MIRROR.git
cd MOBILE-MIRROR
```

### 2. Install Dependencies
```bash
flutter pub get
```

### 3. Configure Platform-Specific Settings

#### Android Configuration
- The `AndroidManifest.xml` is already configured with required permissions
- Minimum SDK: API 21 (Android 5.0)
- Target SDK: API 33+

#### iOS Configuration
- The `Info.plist` is configured with privacy descriptions
- Minimum iOS version: 12.0
- Required: Enable Background Modes capability

### 4. Run the Application
```bash
# Run on Android
flutter run -d android

# Run on iOS
flutter run -d ios

# Build for release
flutter build apk --release  # Android
flutter build ios --release  # iOS
```

## 📱 Usage Guide

### Initial Setup
1. **Grant Permissions**: On first launch, the app will request necessary permissions:
   - Screen recording access
   - App usage statistics
   - Storage access
   - System alert window (Android)

### Sharing Your Screen
1. Open the app and navigate to the Home tab
2. Tap "Share My Screen"
3. Review and accept permissions if prompted
4. Tap "Start Sharing"
5. Share the generated 6-digit access code with the person you want to grant access to
6. The code is valid while sharing is active
7. Tap "Stop Sharing" to end the session

### Requesting Access
1. Open the app and navigate to the Home tab
2. Tap "Request Access"
3. Enter the 6-digit access code provided by the device owner
4. Tap "Connect"
5. Once connected, you can view the remote device's screen and app history
6. Disconnect anytime from the Connections tab

### Managing Connections
1. Navigate to the "Connections" tab
2. View all active connections (sharing and viewing)
3. See connection details (device name, connection time)
4. Tap the close icon to disconnect any connection

### Viewing App History
1. Navigate to the "History" tab
2. View list of apps and their usage statistics
3. See usage duration for each app
4. Check when apps were last used
5. Identify currently active apps (green indicator)

## 🔒 Security & Privacy

### Security Features
- **Encrypted Connections**: All data transmission is encrypted
- **Access Code System**: Secure 6-digit codes for connection authorization
- **Permission-Based Access**: Users must explicitly grant permissions
- **Session Management**: Connections can be terminated instantly
- **Secure Storage**: Sensitive data stored using platform-specific secure storage

### Privacy Considerations
- **User Consent**: All access requires explicit user approval
- **No Background Recording**: Screen recording only active when explicitly enabled
- **Local Processing**: App history processed locally on device
- **No Cloud Storage**: No automatic upload of sensitive data
- **Transparent Indicators**: Clear visual indicators when sharing is active

### Best Practices
- Only share access codes with trusted individuals
- Regularly review active connections
- Disconnect unused sessions
- Grant app usage permissions only for legitimate use cases
- Keep the app updated for latest security patches

## 📂 Project Structure

```
MOBILE-MIRROR/
├── lib/
│   ├── main.dart                 # Application entry point
│   ├── models/                   # Data models
│   │   ├── app_usage_info.dart  # App usage data model
│   │   └── connection.dart       # Connection data model
│   ├── providers/                # State management
│   │   └── connection_provider.dart
│   ├── screens/                  # UI screens
│   │   ├── home_screen.dart     # Main home screen
│   │   ├── share_screen.dart    # Screen sharing UI
│   │   └── request_screen.dart  # Access request UI
│   ├── services/                 # Business logic
│   │   ├── permission_service.dart
│   │   ├── screen_mirror_service.dart
│   │   └── app_history_service.dart
│   └── widgets/                  # Reusable widgets
│       ├── connection_card.dart
│       └── app_history_list.dart
├── android/                      # Android-specific code
│   └── app/src/main/
│       └── AndroidManifest.xml  # Android permissions
├── ios/                          # iOS-specific code
│   └── Runner/
│       └── Info.plist           # iOS permissions
├── docs/                         # Additional documentation
├── pubspec.yaml                  # Dependencies
└── README.md                     # This file
```

## 🎨 Design Principles

### User Interface
- **Material Design 3**: Modern, adaptive design system
- **Dark Mode Support**: Automatic theme switching
- **Intuitive Navigation**: Bottom navigation bar for easy access
- **Clear Visual Feedback**: Loading states, success/error messages
- **Accessibility**: Screen reader support, proper contrast ratios

### Code Architecture
- **Separation of Concerns**: Clear separation between UI, business logic, and data
- **Service Layer**: Reusable services for core functionality
- **Provider Pattern**: Reactive state management
- **Type Safety**: Strong typing throughout the codebase
- **Error Handling**: Comprehensive error handling and user feedback

## 🧪 Testing

### Running Tests
```bash
# Run all tests
flutter test

# Run tests with coverage
flutter test --coverage

# Run specific test file
flutter test test/services/permission_service_test.dart
```

### Test Coverage
- Unit tests for services
- Widget tests for UI components
- Integration tests for user flows

## 🐛 Troubleshooting

### Common Issues

#### Permission Denied
- **Solution**: Go to device Settings → Apps → Mobile Mirror → Permissions and enable required permissions

#### Connection Failed
- **Solution**: Ensure both devices are on the same network and access code is correct

#### Screen Recording Not Working
- **Solution**: Check if screen recording permission is granted in system settings

#### App History Empty
- **Solution**: Grant app usage statistics permission through system settings

## 🔄 Future Enhancements

- [ ] Cloud sync for connection history
- [ ] Multi-device simultaneous connections
- [ ] Screen recording export
- [ ] Advanced filtering for app history
- [ ] Biometric authentication
- [ ] QR code-based connection
- [ ] Remote control capabilities
- [ ] Screen annotation tools

## 📄 License

This project is part of a demonstration/educational repository.

## 👥 Contributors

Developed as part of the MOBILE-MIRROR project.

## 📞 Support

For issues, questions, or contributions, please use the GitHub issue tracker.

## 🔗 Related Documentation

- [Flutter Documentation](https://docs.flutter.dev/)
- [Dart Documentation](https://dart.dev/guides)
- [Material Design 3](https://m3.material.io/)
- [Provider Package](https://pub.dev/packages/provider)

---

**Note**: This application requires appropriate permissions and should only be used with explicit consent from all parties involved. Unauthorized screen monitoring or app tracking may violate privacy laws and regulations.
