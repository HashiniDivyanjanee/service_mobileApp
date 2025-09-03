import 'package:flutter/material.dart';
import 'package:freideapos_mobile/views/common/widgets/appbar_widget.dart';
import 'package:freideapos_mobile/views/notifications/widgets/notification_card_widget.dart';

class NotificationScreen extends StatefulWidget {
  NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

final List<Map<String, String>> notifications = [
  {
    'title': 'Sale Refund Issued',
    'message': 'A refund of \$5.00 has been issued.',
    'time': '2:19 PM',
  },
  {
    'title': 'New Sale',
    'message': 'A sale of \$7600 has made.',
    'time': '1:30 PM',
  },
  {
    'title': 'Sale',
    'message': 'A sale of \$25.00 has made.',
    'time': '12:45 PM',
  },
  {
    'title': 'Sale Refund Issued',
    'message': 'A sale of \$120.00 has made.',
    'time': '10:00 AM',
  },

];

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(text: 'Notifications'),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
        child: ListView.builder(
          itemCount: notifications.length,
          itemBuilder: (context, index) {
            final item = notifications[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: NotificationCardWidget(
                title: item['title'] ?? '',
                message: item['message'] ?? '',
                time: item['time'] ?? '',
              ),
            );
          },
        ),
      ),
    );
  }
}
