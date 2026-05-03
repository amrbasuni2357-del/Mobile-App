import 'package:flutter/material.dart';
import '../models/trip_model.dart';
import '../services/hive_service.dart';

class AddTripScreen extends StatefulWidget {
  const AddTripScreen({super.key});

  @override
  State<AddTripScreen> createState() => _AddTripScreenState();
}

class _AddTripScreenState extends State<AddTripScreen> {
  final _startController = TextEditingController();
  final _endController = TextEditingController();
  final _priceController = TextEditingController();
  final _timeController = TextEditingController();

  void _saveTrip() async {
    if (_startController.text.isEmpty || _endController.text.isEmpty) return;

    final newTrip = Trip(
      id: DateTime.now().toString(),
      driverName: 'مستخدم جديد',
      driverImage: 'https://cdn-icons-png.flaticon.com/512/3135/3135715.png',
      driverRating: 5.0,
      startPoint: _startController.text,
      endPoint: _endController.text,
      departureTime: _timeController.text,
      pricePerSeat: int.parse(_priceController.text),
    );

    await HiveService.addTrip(newTrip);
    if (!mounted) return;
    Navigator.pop(context); // العودة للرئيسية بعد الحفظ
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('إضافة رحلة جديدة')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Image.network('https://cdn-icons-png.flaticon.com/512/4320/4320337.png', height: 120),
            const SizedBox(height: 20),
            _buildTextField(_startController, 'نقطة الانطلاق', Icons.location_on),
            const SizedBox(height: 15),
            _buildTextField(_endController, 'وجهة الوصول', Icons.flag),
            const SizedBox(height: 15),
            _buildTextField(_timeController, 'وقت التحرك', Icons.access_time),
            const SizedBox(height: 15),
            _buildTextField(_priceController, 'سعر المقعد', Icons.attach_money, isNumber: true),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _saveTrip,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green[700],
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
              child: const Text('نشر الرحلة الآن', style: TextStyle(color: Colors.white, fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label, IconData icon, {bool isNumber = false}) {
    return TextField(
      controller: controller,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.green),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
      ),
    );
  }
}