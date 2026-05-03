import 'package:flutter/material.dart';
import 'home_screen.dart';
// تأكد من إنشاء ملف register_screen.dart أولاً
import 'register_screen.dart'; 

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // وحدة تحكم واحدة تقبل الهاتف أو البريد
  final _userController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                // لوجو بسيط
                const Icon(Icons.directions_car, size: 90, color: Colors.green),
                const SizedBox(height: 10),
                const Text("تسجيل الدخول", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                const SizedBox(height: 30),
                
                // حقل الإيميل أو الهاتف
                _inputField(_userController, "البريد الإلكتروني أو الهاتف", Icons.person),
                const SizedBox(height: 15),
                
                // حقل كلمة السر
                _inputField(_passwordController, "كلمة المرور", Icons.lock, isPassword: true),
                const SizedBox(height: 25),
                
                // زر الدخول
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => const HomeScreen()),
                      );
                    },
                    child: const Text("دخول", style: TextStyle(color: Colors.white, fontSize: 18)),
                  ),
                ),

                const SizedBox(height: 20),

                // رابط إنشاء حساب جديد
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const RegisterScreen()),
                        );
                      },
                      child: const Text("أنشئ حساباً جديداً", 
                        style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                    ),
                    const Text("ليس لديك حساب؟"),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ويدجت بسيطة لعمل الحقول بسرعة[cite: 3, 5]
  Widget _inputField(TextEditingController controller, String hint, IconData icon, {bool isPassword = false}) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      textAlign: TextAlign.right,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon, color: Colors.green),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}