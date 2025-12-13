/// Model representing app usage information
class AppUsageInfo {
  final String appName;
  final String packageName;
  final Duration usageDuration;
  final DateTime timestamp;
  final bool isActive;

  AppUsageInfo({
    required this.appName,
    required this.packageName,
    required this.usageDuration,
    required this.timestamp,
    this.isActive = false,
  });

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'appName': appName,
      'packageName': packageName,
      'usageDuration': usageDuration.inSeconds,
      'timestamp': timestamp.toIso8601String(),
      'isActive': isActive,
    };
  }

  /// Create from JSON
  factory AppUsageInfo.fromJson(Map<String, dynamic> json) {
    return AppUsageInfo(
      appName: json['appName'] as String,
      packageName: json['packageName'] as String,
      usageDuration: Duration(seconds: json['usageDuration'] as int),
      timestamp: DateTime.parse(json['timestamp'] as String),
      isActive: json['isActive'] as bool? ?? false,
    );
  }

  /// Get formatted usage duration
  String get formattedDuration {
    final hours = usageDuration.inHours;
    final minutes = usageDuration.inMinutes.remainder(60);
    
    if (hours > 0) {
      return '${hours}h ${minutes}m';
    }
    return '${minutes}m';
  }
}
