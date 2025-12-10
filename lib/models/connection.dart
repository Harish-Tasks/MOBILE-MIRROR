/// Model representing a connection between devices
class Connection {
  final String id;
  final String deviceName;
  final String deviceId;
  final ConnectionType type;
  final ConnectionStatus status;
  final DateTime connectedAt;

  Connection({
    required this.id,
    required this.deviceName,
    required this.deviceId,
    required this.type,
    required this.status,
    required this.connectedAt,
  });

  /// Copy with method for immutable updates
  Connection copyWith({
    String? id,
    String? deviceName,
    String? deviceId,
    ConnectionType? type,
    ConnectionStatus? status,
    DateTime? connectedAt,
  }) {
    return Connection(
      id: id ?? this.id,
      deviceName: deviceName ?? this.deviceName,
      deviceId: deviceId ?? this.deviceId,
      type: type ?? this.type,
      status: status ?? this.status,
      connectedAt: connectedAt ?? this.connectedAt,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'deviceName': deviceName,
      'deviceId': deviceId,
      'type': type.name,
      'status': status.name,
      'connectedAt': connectedAt.toIso8601String(),
    };
  }

  /// Create from JSON
  factory Connection.fromJson(Map<String, dynamic> json) {
    return Connection(
      id: json['id'] as String,
      deviceName: json['deviceName'] as String,
      deviceId: json['deviceId'] as String,
      type: ConnectionType.values.firstWhere(
        (e) => e.name == json['type'],
      ),
      status: ConnectionStatus.values.firstWhere(
        (e) => e.name == json['status'],
      ),
      connectedAt: DateTime.parse(json['connectedAt'] as String),
    );
  }
}

/// Type of connection
enum ConnectionType {
  sharing,  // This device is sharing
  viewing,  // This device is viewing
}

/// Status of connection
enum ConnectionStatus {
  pending,
  connected,
  disconnected,
  error,
}
