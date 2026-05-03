import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الملف الشخصي'), centerTitle: true),
      body: Column(
        children: [
          const SizedBox(height: 20),
          const CircleAvatar(
            radius: 50,
            backgroundImage: NetworkImage('https://cdn-icons-png.flaticon.com/512/3135/3135715.png'),
          ),
          const SizedBox(height: 10),
          const Text('أحمد محمد', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const Text('تقييم السائق: 4.8 ⭐', style: TextStyle(color: Colors.orange)),
          const Divider(height: 40),
          _buildProfileOption(Icons.history, 'تاريخ العمليات'),
          _buildProfileOption(Icons.payment, 'طرق الدفع'),
          _buildProfileOption(Icons.settings, 'الإعدادات'),
          _buildProfileOption(Icons.logout, 'تسجيل الخروج', color: Colors.red),
        ],
      ),
    );
  }

  Widget _buildProfileOption(IconData icon, String title, {Color color = Colors.black}) {
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(title, style: TextStyle(color: color)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
    );
  }
}