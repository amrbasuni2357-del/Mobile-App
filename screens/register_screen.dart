import 'package:flutter/material.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("إنشاء حساب"), backgroundColor: Colors.green),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const Icon(Icons.person_add, size: 70, color: Colors.green),
              const SizedBox(height: 20),
              
              // الحقول المطلوبة
              _input("الاسم الأول", Icons.person),
              _input("الاسم الثاني", Icons.person_outline),
              _input("تاريخ الميلاد", Icons.calendar_today),
              _input("البريد الإلكتروني", Icons.email),
              
              const SizedBox(height: 30),
              
              // زر الإنشاء
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  onPressed: () => Navigator.pop(context), // يرجعك لصفحة الدخول
                  child: const Text("إنشاء الحساب", style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // دالة بسيطة لعمل أي حقل إدخال في سطر واحد
  Widget _input(String hint, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        textAlign: TextAlign.right,
        decoration: InputDecoration(
          hintText: hint,
          prefixIcon: Icon(icon, color: Colors.green),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }
}