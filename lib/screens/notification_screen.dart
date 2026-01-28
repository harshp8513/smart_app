import 'package:flutter/material.dart';
import '../services/notification_service.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({Key? key}) : super(key: key);

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  bool _pushNotifications = true;
  bool _emailNotifications = false;
  bool _smsNotifications = false;
  bool _postUpdates = true;
  bool _favoritesUpdates = true;
  bool _systemAlerts = true;

  void _testNotification(String type) {
    switch (type) {
      case 'success':
        NotificationService.showSuccessNotification(
          context,
          'This is a success notification!',
        );
        break;
      case 'error':
        NotificationService.showErrorNotification(
          context,
          'This is an error notification!',
        );
        break;
      case 'info':
        NotificationService.showNotification(
          context,
          'This is an info notification!',
        );
        break;
      case 'dialog':
        NotificationService.showNotificationDialog(
          context,
          'Test Notification',
          'This is a test notification dialog with detailed information.',
        );
        break;
    }
  }

  void _showNotificationPreview() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Notification Preview',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue),
              ),
              child: Row(
                children: [
                  Icon(Icons.notifications, color: Colors.blue.shade700),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'New Post Available',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Check out the latest posts on your feed',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notification Settings'),
      ),
      body: ListView(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(16),
            color: Theme.of(context).primaryColor.withOpacity(0.1),
            child: Row(
              children: [
                Icon(
                  Icons.notifications_active,
                  size: 40,
                  color: Theme.of(context).primaryColor,
                ),
                const SizedBox(width: 16),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Notification Preferences',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Customize how you receive notifications',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          // Notification Channels
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'NOTIFICATION CHANNELS',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),
          SwitchListTile(
            secondary: const Icon(Icons.phone_android),
            title: const Text('Push Notifications'),
            subtitle: const Text('Receive notifications on your device'),
            value: _pushNotifications,
            onChanged: (value) {
              setState(() {
                _pushNotifications = value;
              });
              NotificationService.showNotification(
                context,
                value
                    ? 'Push notifications enabled'
                    : 'Push notifications disabled',
              );
            },
          ),
          SwitchListTile(
            secondary: const Icon(Icons.email),
            title: const Text('Email Notifications'),
            subtitle: const Text('Receive notifications via email'),
            value: _emailNotifications,
            onChanged: (value) {
              setState(() {
                _emailNotifications = value;
              });
              NotificationService.showNotification(
                context,
                value
                    ? 'Email notifications enabled'
                    : 'Email notifications disabled',
              );
            },
          ),
          SwitchListTile(
            secondary: const Icon(Icons.sms),
            title: const Text('SMS Notifications'),
            subtitle: const Text('Receive notifications via SMS'),
            value: _smsNotifications,
            onChanged: (value) {
              setState(() {
                _smsNotifications = value;
              });
              NotificationService.showNotification(
                context,
                value ? 'SMS notifications enabled' : 'SMS notifications disabled',
              );
            },
          ),
          
          const Divider(),
          
          // Notification Types
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'NOTIFICATION TYPES',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),
          SwitchListTile(
            secondary: const Icon(Icons.article),
            title: const Text('Post Updates'),
            subtitle: const Text('New posts and updates'),
            value: _postUpdates,
            onChanged: (value) {
              setState(() {
                _postUpdates = value;
              });
            },
          ),
          SwitchListTile(
            secondary: const Icon(Icons.favorite),
            title: const Text('Favorites Updates'),
            subtitle: const Text('Updates from your favorite posts'),
            value: _favoritesUpdates,
            onChanged: (value) {
              setState(() {
                _favoritesUpdates = value;
              });
            },
          ),
          SwitchListTile(
            secondary: const Icon(Icons.warning),
            title: const Text('System Alerts'),
            subtitle: const Text('Important system notifications'),
            value: _systemAlerts,
            onChanged: (value) {
              setState(() {
                _systemAlerts = value;
              });
            },
          ),
          
          const Divider(),
          
          // Test Notifications
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'TEST NOTIFICATIONS',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                ElevatedButton.icon(
                  onPressed: () => _testNotification('success'),
                  icon: const Icon(Icons.check_circle),
                  label: const Text('Test Success Notification'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    minimumSize: const Size(double.infinity, 48),
                  ),
                ),
                const SizedBox(height: 8),
                ElevatedButton.icon(
                  onPressed: () => _testNotification('error'),
                  icon: const Icon(Icons.error),
                  label: const Text('Test Error Notification'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    minimumSize: const Size(double.infinity, 48),
                  ),
                ),
                const SizedBox(height: 8),
                ElevatedButton.icon(
                  onPressed: () => _testNotification('info'),
                  icon: const Icon(Icons.info),
                  label: const Text('Test Info Notification'),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 48),
                  ),
                ),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: () => _testNotification('dialog'),
                  icon: const Icon(Icons.open_in_new),
                  label: const Text('Test Dialog Notification'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 48),
                  ),
                ),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: _showNotificationPreview,
                  icon: const Icon(Icons.preview),
                  label: const Text('Preview Notification'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 48),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
