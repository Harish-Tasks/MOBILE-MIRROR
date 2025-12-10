import 'dart:async';
import '../models/app_usage_info.dart';

/// Service to handle app history and usage tracking
class AppHistoryService {
  final List<AppUsageInfo> _appHistory = [];
  StreamController<List<AppUsageInfo>>? _historyStreamController;

  AppHistoryService() {
    _historyStreamController = StreamController<List<AppUsageInfo>>.broadcast();
  }

  /// Start tracking app usage
  Future<bool> startTracking() async {
    try {
      // In a real implementation, this would use app_usage package
      // or native platform channels to track app usage
      _simulateAppUsageTracking();
      return true;
    } catch (e) {
      print('Failed to start app tracking: $e');
      return false;
    }
  }

  /// Stop tracking app usage
  Future<bool> stopTracking() async {
    try {
      // Stop tracking logic
      return true;
    } catch (e) {
      print('Failed to stop app tracking: $e');
      return false;
    }
  }

  /// Get app usage history for a specific time range
  Future<List<AppUsageInfo>> getAppUsageHistory({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    // Filter history based on date range
    if (startDate == null || endDate == null) {
      return _appHistory;
    }

    return _appHistory.where((app) {
      return app.timestamp.isAfter(startDate) && 
             app.timestamp.isBefore(endDate);
    }).toList();
  }

  /// Get currently running apps
  Future<List<AppUsageInfo>> getCurrentlyRunningApps() async {
    try {
      // In real implementation, use platform channels to get running apps
      return _appHistory.where((app) => app.isActive).toList();
    } catch (e) {
      print('Failed to get running apps: $e');
      return [];
    }
  }

  /// Get app usage stream
  Stream<List<AppUsageInfo>> get appHistoryStream => 
      _historyStreamController!.stream;

  /// Simulate app usage tracking (for demonstration)
  void _simulateAppUsageTracking() {
    // This is a simulation - real implementation would use native APIs
    final demoApps = [
      AppUsageInfo(
        appName: 'Chrome',
        packageName: 'com.android.chrome',
        usageDuration: const Duration(minutes: 45),
        timestamp: DateTime.now().subtract(const Duration(hours: 1)),
        isActive: false,
      ),
      AppUsageInfo(
        appName: 'WhatsApp',
        packageName: 'com.whatsapp',
        usageDuration: const Duration(minutes: 30),
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        isActive: false,
      ),
      AppUsageInfo(
        appName: 'Instagram',
        packageName: 'com.instagram.android',
        usageDuration: const Duration(minutes: 20),
        timestamp: DateTime.now().subtract(const Duration(hours: 3)),
        isActive: false,
      ),
    ];

    _appHistory.addAll(demoApps);
    _historyStreamController?.add(_appHistory);
  }

  /// Clear app history
  void clearHistory() {
    _appHistory.clear();
    _historyStreamController?.add(_appHistory);
  }

  /// Dispose resources
  void dispose() {
    _historyStreamController?.close();
  }
}
