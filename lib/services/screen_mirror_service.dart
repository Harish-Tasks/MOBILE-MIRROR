import 'dart:async';
import 'dart:typed_data';
import 'package:flutter/services.dart';

/// Service to handle screen mirroring functionality
class ScreenMirrorService {
  static const platform = MethodChannel('com.mobilemirror/screen');
  
  StreamController<Uint8List>? _screenStreamController;
  bool _isRecording = false;

  /// Start screen recording/mirroring
  Future<bool> startScreenMirror() async {
    try {
      _screenStreamController = StreamController<Uint8List>.broadcast();
      final result = await platform.invokeMethod('startScreenCapture');
      _isRecording = result as bool;
      return _isRecording;
    } on PlatformException catch (e) {
      print('Failed to start screen mirror: ${e.message}');
      return false;
    }
  }

  /// Stop screen recording/mirroring
  Future<bool> stopScreenMirror() async {
    try {
      final result = await platform.invokeMethod('stopScreenCapture');
      _isRecording = false;
      await _screenStreamController?.close();
      _screenStreamController = null;
      return result as bool;
    } on PlatformException catch (e) {
      print('Failed to stop screen mirror: ${e.message}');
      return false;
    }
  }

  /// Get the screen stream
  Stream<Uint8List>? get screenStream => _screenStreamController?.stream;

  /// Check if screen mirroring is active
  bool get isRecording => _isRecording;

  /// Capture a single screenshot
  Future<Uint8List?> captureScreenshot() async {
    try {
      final result = await platform.invokeMethod('captureScreenshot');
      return result as Uint8List?;
    } on PlatformException catch (e) {
      print('Failed to capture screenshot: ${e.message}');
      return null;
    }
  }

  /// Get current screen resolution
  Future<Map<String, int>> getScreenResolution() async {
    try {
      final result = await platform.invokeMethod('getScreenResolution');
      return Map<String, int>.from(result as Map);
    } on PlatformException catch (e) {
      print('Failed to get screen resolution: ${e.message}');
      return {'width': 0, 'height': 0};
    }
  }

  /// Dispose resources
  void dispose() {
    _screenStreamController?.close();
  }
}
