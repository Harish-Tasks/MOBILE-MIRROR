import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/screen_mirror_service.dart';
import '../services/permission_service.dart';
import '../models/connection.dart';
import '../providers/connection_provider.dart';

class ShareScreen extends StatefulWidget {
  const ShareScreen({super.key});

  @override
  State<ShareScreen> createState() => _ShareScreenState();
}

class _ShareScreenState extends State<ShareScreen> {
  bool _isSharing = false;
  String? _accessCode;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Share My Screen'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(
              Icons.screen_share,
              size: 100,
              color: Colors.deepPurple,
            ),
            const SizedBox(height: 24),
            const Text(
              'Share Your Screen',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Allow another device to view your screen and app history',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 32),
            if (_accessCode != null) ...[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      const Text(
                        'Access Code',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _accessCode!,
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 4,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Share this code with the person you want to grant access',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
            ElevatedButton(
              onPressed: _isSharing ? _stopSharing : _startSharing,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
                backgroundColor: _isSharing ? Colors.red : Colors.deepPurple,
              ),
              child: Text(
                _isSharing ? 'Stop Sharing' : 'Start Sharing',
                style: const TextStyle(fontSize: 18),
              ),
            ),
            if (_isSharing) ...[
              const SizedBox(height: 16),
              const Card(
                color: Colors.amber,
                child: Padding(
                  padding: EdgeInsets.all(12.0),
                  child: Row(
                    children: [
                      Icon(Icons.warning, color: Colors.black87),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Your screen is being shared',
                          style: TextStyle(color: Colors.black87),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _startSharing() async {
    final permissionService = context.read<PermissionService>();
    final hasPermissions = await permissionService.checkAllPermissions();

    if (!hasPermissions) {
      if (mounted) {
        _showPermissionDialog();
      }
      return;
    }

    final screenMirrorService = context.read<ScreenMirrorService>();
    final success = await screenMirrorService.startScreenMirror();

    if (success) {
      setState(() {
        _isSharing = true;
        _accessCode = _generateAccessCode();
      });

      // Add connection to provider
      final connectionProvider = context.read<ConnectionProvider>();
      connectionProvider.addConnection(
        Connection(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          deviceName: 'Shared Device',
          deviceId: _accessCode!,
          type: ConnectionType.sharing,
          status: ConnectionStatus.connected,
          connectedAt: DateTime.now(),
        ),
      );
    }
  }

  Future<void> _stopSharing() async {
    final screenMirrorService = context.read<ScreenMirrorService>();
    await screenMirrorService.stopScreenMirror();

    setState(() {
      _isSharing = false;
      _accessCode = null;
    });
  }

  String _generateAccessCode() {
    // Generate a 6-digit access code
    return (100000 + DateTime.now().millisecondsSinceEpoch % 900000).toString();
  }

  void _showPermissionDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Permissions Required'),
        content: const Text(
          'This app needs screen recording and app usage permissions to function properly.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.read<PermissionService>().openAppSettings();
            },
            child: const Text('Open Settings'),
          ),
        ],
      ),
    );
  }
}
