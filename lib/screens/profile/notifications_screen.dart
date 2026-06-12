import 'package:flutter/material.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool _groupNotifications = true;
  bool _chatNotifications = true;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SwitchListTile(
            title: const Text('Group Notifications',
                style: TextStyle(fontWeight: FontWeight.w600)),
            subtitle: const Text('Message and status alerts from groups'),
            value: _groupNotifications,
            onChanged: (val) => setState(() => _groupNotifications = val),
            activeThumbColor: colors.primary,
          ),
          SwitchListTile(
            title: const Text('Chat Notifications',
                style: TextStyle(fontWeight: FontWeight.w600)),
            subtitle: const Text('Individual message and call alerts'),
            value: _chatNotifications,
            onChanged: (val) => setState(() => _chatNotifications = val),
            activeThumbColor: colors.primary,
          ),
          const SizedBox(height: 20),
          Center(
            child: Text(
              'Other notification settings coming soon.',
              style: TextStyle(color: colors.onSurfaceVariant),
            ),
          ),
        ],
      ),
    );
  }
}