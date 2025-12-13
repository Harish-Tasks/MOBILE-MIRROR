# Mobile Mirror - Architecture Documentation

## Overview

Mobile Mirror is built using a clean, layered architecture that separates concerns and promotes maintainability, testability, and scalability.

## Architecture Layers

### 1. Presentation Layer (UI)
**Location**: `lib/screens/` and `lib/widgets/`

This layer handles all user interface components and user interactions.

#### Components:
- **Screens**: Full-page views that represent major application features
  - `HomeScreen`: Main navigation hub with bottom navigation
  - `ShareScreen`: Interface for sharing device screen
  - `RequestScreen`: Interface for requesting access to remote device
  
- **Widgets**: Reusable UI components
  - `ConnectionCard`: Displays connection information
  - `AppHistoryList`: Displays app usage history

**Responsibilities**:
- Render UI based on state
- Handle user input
- Display data from providers
- Navigate between screens

### 2. Business Logic Layer (Services)
**Location**: `lib/services/`

This layer contains the core business logic and functionality.

#### Services:
- **PermissionService**: Manages all permission requests
  - Runtime permission handling
  - Permission status checking
  - Opening system settings

- **ScreenMirrorService**: Handles screen mirroring functionality
  - Start/stop screen capture
  - Screenshot capture
  - Screen resolution management
  - Uses platform channels for native functionality

- **AppHistoryService**: Manages app usage tracking
  - Track app usage statistics
  - Query app history
  - Monitor currently running apps

**Responsibilities**:
- Implement business rules
- Communicate with native platform
- Handle data processing
- Manage system resources

### 3. State Management Layer (Providers)
**Location**: `lib/providers/`

This layer manages application state using the Provider pattern.

#### Providers:
- **ConnectionProvider**: Manages device connections
  - Add/remove connections
  - Update connection status
  - Query connections

**Responsibilities**:
- Hold application state
- Notify listeners of state changes
- Provide state access to UI components

### 4. Data Layer (Models)
**Location**: `lib/models/`

This layer defines data structures and models.

#### Models:
- **AppUsageInfo**: Represents app usage data
  - App name, package name
  - Usage duration
  - Timestamp and active status

- **Connection**: Represents device connection
  - Connection ID and device info
  - Connection type (sharing/viewing)
  - Connection status

**Responsibilities**:
- Define data structures
- Provide serialization/deserialization
- Encapsulate data validation

### 5. Platform Layer (Native Code)
**Location**: `android/` and `ios/`

This layer contains platform-specific implementations.

**Responsibilities**:
- Access platform-specific APIs
- Handle permissions at OS level
- Implement native screen capture
- Access device information

## Data Flow

```
User Input → UI Component → Provider/Service → Native Platform
                ↓              ↓
           State Change    Platform Response
                ↓              ↓
           UI Update ← Provider Update
```

### Example: Starting Screen Share

1. User taps "Start Sharing" button (`ShareScreen`)
2. UI calls `ScreenMirrorService.startScreenMirror()`
3. Service uses platform channel to request native screen capture
4. Native code requests system permissions
5. If granted, service returns success
6. UI updates state to show sharing is active
7. `ConnectionProvider` adds new connection
8. UI displays access code and updates connection list

## Communication Patterns

### UI ↔ State Management
- Uses Provider pattern for reactive updates
- UI listens to provider changes via `Consumer` or `watch`
- UI triggers state changes via provider methods

### State Management ↔ Services
- Providers can depend on services
- Services are created via dependency injection
- Services are stateless and reusable

### Services ↔ Native Platform
- Uses Flutter method channels
- Services invoke native methods
- Native code returns results via Future/Stream

## Security Architecture

### Permission Management
- All sensitive operations require explicit permissions
- Permissions checked before operations
- Users guided to settings if permissions denied

### Data Security
- Connections encrypted using `encrypt` package
- Sensitive data stored in `flutter_secure_storage`
- Access codes generated randomly
- No data stored in plain text

### Access Control
- Code-based authentication for connections
- User must actively approve sharing
- Sessions can be terminated anytime
- No background operations without user consent

## Error Handling

### Service Level
- Try-catch blocks for platform channel calls
- Graceful degradation if features unavailable
- Error logging for debugging

### UI Level
- User-friendly error messages
- Fallback UI for error states
- Guidance for resolving issues

## Scalability Considerations

### Extensibility
- Service layer can be extended with new features
- New providers can be added easily
- Platform-specific implementations can be swapped

### Performance
- Efficient state management with Provider
- Lazy loading of services
- Stream-based data updates where appropriate

### Testing
- Services can be mocked for testing
- UI components testable independently
- Platform channels can be mocked

## Design Patterns Used

1. **Provider Pattern**: For state management and dependency injection
2. **Service Pattern**: For business logic separation
3. **Repository Pattern**: For data access (in models)
4. **Observer Pattern**: For reactive UI updates
5. **Factory Pattern**: For model creation from JSON

## Dependencies Management

### Core Dependencies
- Flutter SDK: Framework foundation
- Provider: State management
- Permission Handler: Permission management

### Platform Dependencies
- Method Channels: Flutter ↔ Native communication
- Platform-specific APIs: Screen capture, app usage

## Future Architecture Improvements

1. **Repository Layer**: Add explicit repository layer for data persistence
2. **Use Cases**: Separate business logic into use case classes
3. **Dependency Injection**: Consider using GetIt for DI
4. **Event Bus**: For decoupled component communication
5. **Offline Support**: Add local data caching and sync

## Folder Structure Rationale

```
lib/
├── main.dart              # App entry point, provider setup
├── models/                # Pure data classes
├── providers/             # State management
├── screens/               # Full-page UI components
├── services/              # Business logic & platform interaction
├── utils/                 # Helper functions (future)
└── widgets/               # Reusable UI components
```

This structure promotes:
- **Separation of Concerns**: Each folder has single responsibility
- **Discoverability**: Easy to find related code
- **Scalability**: Can grow without restructuring
- **Testability**: Each layer can be tested independently

## Conclusion

The Mobile Mirror architecture is designed to be:
- **Maintainable**: Clear separation of concerns
- **Testable**: Layered architecture supports testing
- **Scalable**: Easy to add new features
- **Secure**: Security built into architecture
- **Cross-platform**: Platform-specific code isolated
