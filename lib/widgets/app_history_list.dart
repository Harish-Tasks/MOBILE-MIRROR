import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/app_history_service.dart';
import '../models/app_usage_info.dart';

class AppHistoryList extends StatefulWidget {
  const AppHistoryList({super.key});

  @override
  State<AppHistoryList> createState() => _AppHistoryListState();
}

class _AppHistoryListState extends State<AppHistoryList> {
  List<AppUsageInfo> _appHistory = [];

  @override
  void initState() {
    super.initState();
    _loadAppHistory();
  }

  Future<void> _loadAppHistory() async {
    final appHistoryService = context.read<AppHistoryService>();
    await appHistoryService.startTracking();
    
    final history = await appHistoryService.getAppUsageHistory();
    setState(() {
      _appHistory = history;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_appHistory.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.history, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              'No app history available',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _appHistory.length,
      itemBuilder: (context, index) {
        final app = _appHistory[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.deepPurple,
              child: Text(
                app.appName[0].toUpperCase(),
                style: const TextStyle(color: Colors.white),
              ),
            ),
            title: Text(app.appName),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Usage: ${app.formattedDuration}',
                  style: const TextStyle(fontSize: 12),
                ),
                Text(
                  'Last used: ${_formatTime(app.timestamp)}',
                  style: const TextStyle(fontSize: 12),
                ),
              ],
            ),
            trailing: app.isActive
                ? const Icon(Icons.circle, color: Colors.green, size: 12)
                : null,
          ),
        );
      },
    );
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final difference = now.difference(time);

    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }
}
