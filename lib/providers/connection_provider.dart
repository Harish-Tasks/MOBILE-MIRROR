import 'package:flutter/foundation.dart';
import '../models/connection.dart';

/// Provider to manage connections between devices
class ConnectionProvider extends ChangeNotifier {
  final List<Connection> _connections = [];

  /// Get all connections
  List<Connection> get connections => List.unmodifiable(_connections);

  /// Add a new connection
  void addConnection(Connection connection) {
    _connections.add(connection);
    notifyListeners();
  }

  /// Remove a connection by ID
  void removeConnection(String connectionId) {
    _connections.removeWhere((conn) => conn.id == connectionId);
    notifyListeners();
  }

  /// Update connection status
  void updateConnectionStatus(String connectionId, ConnectionStatus status) {
    final index = _connections.indexWhere((conn) => conn.id == connectionId);
    if (index != -1) {
      _connections[index] = _connections[index].copyWith(status: status);
      notifyListeners();
    }
  }

  /// Get connection by ID
  Connection? getConnection(String connectionId) {
    try {
      return _connections.firstWhere((conn) => conn.id == connectionId);
    } catch (e) {
      return null;
    }
  }

  /// Get active connections
  List<Connection> get activeConnections {
    return _connections
        .where((conn) => conn.status == ConnectionStatus.connected)
        .toList();
  }

  /// Clear all connections
  void clearConnections() {
    _connections.clear();
    notifyListeners();
  }
}
