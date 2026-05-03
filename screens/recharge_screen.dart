import 'package:flutter/material.dart';

class TopUpScreen extends StatelessWidget {
  const TopUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('شحن المحفظة'),
        backgroundColor: Colors.green[700],
       ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'اختر مبلغ الشحن',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            // عرض مبالغ جاهزة للاختيار
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildAmountChip(context, '50 ج.م'),
                _buildAmountChip(context, '100 ج.م'),
                _buildAmountChip(context, '200 ج.م'),
              ],
            ),
            const SizedBox(height: 30),
            TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'أو أدخل مبلغاً آخر',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                prefixIcon: const Icon(Icons.account_balance_wallet, color: Colors.green),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                // هنا يتم وضع منطق الدفع لاحقاً
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('جاري الانتقال لبوابة الدفع...')),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green[700],
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
              child: const Text('تأكيد الشحن', style: TextStyle(color: Colors.white, fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAmountChip(BuildContext context, String amount) {
    return ActionChip(
      label: Text(amount),
      onPressed: () {},
      backgroundColor: Colors.green[50],
      labelStyle: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
    );
  }
}