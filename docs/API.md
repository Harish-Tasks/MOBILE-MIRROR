# API Documentation

## Service APIs

### PermissionService

Service for managing app permissions.

#### Methods

##### `requestAllPermissions()`
Request all necessary permissions for the app.

**Returns**: `Future<bool>`
- `true` if all permissions granted
- `false` if any permission denied

**Example**:
```dart
final permissionService = PermissionService();
final granted = await permissionService.requestAllPermissions();
if (granted) {
  // Proceed with app functionality
}
```

##### `requestScreenRecordingPermission()`
Request screen recording permission.

**Returns**: `Future<bool>`

##### `requestAppUsagePermission()`
Request app usage statistics permission.

**Returns**: `Future<bool>`

##### `requestStoragePermission()`
Request storage access permission.

**Returns**: `Future<bool>`

##### `checkAllPermissions()`
Check if all permissions are granted.

**Returns**: `Future<bool>`

##### `openAppSettings()`
Open app settings for manual permission grant.

**Returns**: `Future<void>`

---

### ScreenMirrorService

Service for screen mirroring functionality.

#### Methods

##### `startScreenMirror()`
Start screen recording/mirroring.

**Returns**: `Future<bool>`
- `true` if screen mirroring started successfully
- `false` if failed to start

**Example**:
```dart
final screenService = ScreenMirrorService();
final started = await screenService.startScreenMirror();
```

##### `stopScreenMirror()`
Stop screen recording/mirroring.

**Returns**: `Future<bool>`

##### `captureScreenshot()`
Capture a single screenshot.

**Returns**: `Future<Uint8List?>`
- Returns image bytes if successful
- Returns `null` if failed

**Example**:
```dart
final screenshot = await screenService.captureScreenshot();
if (screenshot != null) {
  // Use screenshot bytes
}
```

##### `getScreenResolution()`
Get current screen resolution.

**Returns**: `Future<Map<String, int>>`

**Response**:
```dart
{
  'width': 1080,
  'height': 1920
}
```

#### Properties

##### `screenStream`
Get the screen stream for real-time updates.

**Type**: `Stream<Uint8List>?`

##### `isRecording`
Check if screen mirroring is active.

**Type**: `bool`

##### `dispose()`
Dispose resources and cleanup.

**Returns**: `void`

---

### AppHistoryService

Service for app usage tracking.

#### Methods

##### `startTracking()`
Start tracking app usage.

**Returns**: `Future<bool>`

**Example**:
```dart
final historyService = AppHistoryService();
await historyService.startTracking();
```

##### `stopTracking()`
Stop tracking app usage.

**Returns**: `Future<bool>`

##### `getAppUsageHistory({DateTime? startDate, DateTime? endDate})`
Get app usage history for a specific time range.

**Parameters**:
- `startDate` (optional): Start date for filtering
- `endDate` (optional): End date for filtering

**Returns**: `Future<List<AppUsageInfo>>`

**Example**:
```dart
final history = await historyService.getAppUsageHistory(
  startDate: DateTime.now().subtract(Duration(days: 7)),
  endDate: DateTime.now(),
);
```

##### `getCurrentlyRunningApps()`
Get list of currently running apps.

**Returns**: `Future<List<AppUsageInfo>>`

##### `clearHistory()`
Clear all app history.

**Returns**: `void`

#### Properties

##### `appHistoryStream`
Stream of app history updates.

**Type**: `Stream<List<AppUsageInfo>>`

##### `dispose()`
Dispose resources.

**Returns**: `void`

---

## Provider APIs

### ConnectionProvider

Provider for managing device connections.

#### Methods

##### `addConnection(Connection connection)`
Add a new connection.

**Parameters**:
- `connection`: Connection object to add

**Returns**: `void`

**Example**:
```dart
final provider = context.read<ConnectionProvider>();
provider.addConnection(
  Connection(
    id: 'unique-id',
    deviceName: 'Phone',
    deviceId: '123456',
    type: ConnectionType.sharing,
    status: ConnectionStatus.connected,
    connectedAt: DateTime.now(),
  ),
);
```

##### `removeConnection(String connectionId)`
Remove a connection by ID.

**Parameters**:
- `connectionId`: ID of connection to remove

**Returns**: `void`

##### `updateConnectionStatus(String connectionId, ConnectionStatus status)`
Update connection status.

**Parameters**:
- `connectionId`: ID of connection to update
- `status`: New status

**Returns**: `void`

##### `getConnection(String connectionId)`
Get connection by ID.

**Parameters**:
- `connectionId`: ID of connection

**Returns**: `Connection?`

##### `clearConnections()`
Clear all connections.

**Returns**: `void`

#### Properties

##### `connections`
Get all connections.

**Type**: `List<Connection>`

##### `activeConnections`
Get only active (connected) connections.

**Type**: `List<Connection>`

---

## Model APIs

### AppUsageInfo

Model representing app usage information.

#### Constructor

```dart
AppUsageInfo({
  required String appName,
  required String packageName,
  required Duration usageDuration,
  required DateTime timestamp,
  bool isActive = false,
})
```

#### Properties

- `appName`: Name of the application
- `packageName`: Package identifier
- `usageDuration`: How long app was used
- `timestamp`: When app was used
- `isActive`: Whether app is currently active

#### Methods

##### `toJson()`
Convert to JSON representation.

**Returns**: `Map<String, dynamic>`

##### `fromJson(Map<String, dynamic> json)`
Create from JSON.

**Returns**: `AppUsageInfo`

##### `formattedDuration`
Get formatted usage duration string.

**Type**: `String`
**Returns**: e.g., "2h 30m" or "45m"

---

### Connection

Model representing a device connection.

#### Constructor

```dart
Connection({
  required String id,
  required String deviceName,
  required String deviceId,
  required ConnectionType type,
  required ConnectionStatus status,
  required DateTime connectedAt,
})
```

#### Properties

- `id`: Unique connection identifier
- `deviceName`: Name of connected device
- `deviceId`: Device identifier (access code)
- `type`: Type of connection (sharing/viewing)
- `status`: Current connection status
- `connectedAt`: Connection timestamp

#### Methods

##### `copyWith({...})`
Create a copy with updated properties.

**Returns**: `Connection`

##### `toJson()`
Convert to JSON representation.

**Returns**: `Map<String, dynamic>`

##### `fromJson(Map<String, dynamic> json)`
Create from JSON.

**Returns**: `Connection`

---

## Enums

### ConnectionType

```dart
enum ConnectionType {
  sharing,  // This device is sharing
  viewing,  // This device is viewing
}
```

### ConnectionStatus

```dart
enum ConnectionStatus {
  pending,      // Connection being established
  connected,    // Active connection
  disconnected, // Connection terminated
  error,        // Connection error
}
```

---

## Platform Channel APIs

### Screen Capture Channel

**Channel Name**: `com.mobilemirror/screen`

#### Methods

##### `startScreenCapture`
Start native screen capture.

**Returns**: `bool`

##### `stopScreenCapture`
Stop native screen capture.

**Returns**: `bool`

##### `captureScreenshot`
Capture a single screenshot.

**Returns**: `Uint8List`

##### `getScreenResolution`
Get screen resolution.

**Returns**: `Map<String, int>`

---

## Usage Examples

### Complete Connection Flow

```dart
// 1. Initialize services
final permissionService = context.read<PermissionService>();
final screenService = context.read<ScreenMirrorService>();
final connectionProvider = context.read<ConnectionProvider>();

// 2. Check permissions
final hasPermissions = await permissionService.checkAllPermissions();
if (!hasPermissions) {
  await permissionService.requestAllPermissions();
}

// 3. Start screen sharing
final success = await screenService.startScreenMirror();

// 4. Create connection
if (success) {
  connectionProvider.addConnection(
    Connection(
      id: DateTime.now().toString(),
      deviceName: 'My Device',
      deviceId: generateAccessCode(),
      type: ConnectionType.sharing,
      status: ConnectionStatus.connected,
      connectedAt: DateTime.now(),
    ),
  );
}

// 5. Later: Stop sharing
await screenService.stopScreenMirror();
connectionProvider.removeConnection(connectionId);
```

### App History Tracking

```dart
// 1. Initialize service
final historyService = context.read<AppHistoryService>();

// 2. Start tracking
await historyService.startTracking();

// 3. Listen to updates
historyService.appHistoryStream.listen((apps) {
  // Update UI with app list
});

// 4. Query history
final lastWeek = await historyService.getAppUsageHistory(
  startDate: DateTime.now().subtract(Duration(days: 7)),
  endDate: DateTime.now(),
);

// 5. Get running apps
final running = await historyService.getCurrentlyRunningApps();
```

---

## Error Handling

All service methods use try-catch blocks and return success/failure indicators. Check return values before proceeding:

```dart
try {
  final success = await screenService.startScreenMirror();
  if (!success) {
    // Handle failure
    showError('Failed to start screen sharing');
  }
} catch (e) {
  // Handle exception
  showError('Error: $e');
}
```

---

## Best Practices

1. **Always check permissions** before using services
2. **Dispose services** when done (call `dispose()`)
3. **Handle errors gracefully** with user-friendly messages
4. **Use providers** for state management, not services
5. **Keep UI responsive** during async operations
6. **Clean up resources** when widgets are disposed
