import 'package:permission_handler/permission_handler.dart';

/// Service to handle all permission requests for the app
class PermissionService {
  /// Request all necessary permissions for the app to function
  Future<bool> requestAllPermissions() async {
    // Request screen recording permission
    final screenRecording = await requestScreenRecordingPermission();
    
    // Request app usage permission
    final appUsage = await requestAppUsagePermission();
    
    // Request storage permission
    final storage = await requestStoragePermission();
    
    return screenRecording && appUsage && storage;
  }

  /// Request screen recording permission
  Future<bool> requestScreenRecordingPermission() async {
    // Note: Screen recording permission is handled differently on Android
    // This would typically require a MediaProjection permission
    return true;
  }

  /// Request app usage statistics permission
  Future<bool> requestAppUsagePermission() async {
    // On Android, this requires PACKAGE_USAGE_STATS permission
    // which needs to be granted through system settings
    final status = await Permission.systemAlertWindow.request();
    return status.isGranted;
  }

  /// Request storage permission
  Future<bool> requestStoragePermission() async {
    final status = await Permission.storage.request();
    return status.isGranted;
  }

  /// Check if all permissions are granted
  Future<bool> checkAllPermissions() async {
    final storage = await Permission.storage.isGranted;
    final systemAlert = await Permission.systemAlertWindow.isGranted;
    
    return storage && systemAlert;
  }

  /// Open app settings to manually grant permissions
  Future<void> openAppSettings() async {
    await openAppSettings();
  }
}
