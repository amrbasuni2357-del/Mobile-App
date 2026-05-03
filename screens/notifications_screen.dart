import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('التنبيهات')),
      body: ListView.builder(
        itemCount: 5,
        itemBuilder: (context, index) => ListTile(
          leading: const CircleAvatar(backgroundColor: Colors.green, child: Icon(Icons.notifications, color: Colors.white)),
          title: Text('تم قبول طلب رحلتك رقم ${index + 1}'),
          subtitle: const Text('منذ 10 دقائق'),
          trailing: const Icon(Icons.circle, size: 10, color: Colors.green),
        ),
      ),
    );
  }
}