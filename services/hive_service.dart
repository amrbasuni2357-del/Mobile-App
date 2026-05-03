import 'package:hive_flutter/hive_flutter.dart';
import '../models/trip_model.dart'; // تأكد من استيراد الموديل الجديد

class HiveService {
  static const String _tripBoxName = 'trips';

  // فتح الصندوق (Box) الخاص بالرحلات
  static Future<Box<Trip>> getTripBox() async {
    return await Hive.openBox<Trip>(_tripBoxName);
  }

  // إضافة رحلة جديدة
  static Future<void> addTrip(Trip trip) async {
    final box = await getTripBox();
    await box.add(trip); // Hive سيتولى التعامل مع الحقول الجديدة تلقائياً
  }

  // جلب كل الرحلات لعرضها في الشاشة الرئيسية أو البحث
  static Future<List<Trip>> getAllTrips() async {
    final box = await getTripBox();
    return box.values.toList();
  }

  // مثال لكيفية البحث باستخدام startPoint و endPoint الجديدين
  static Future<List<Trip>> searchTrips(String start, String end) async {
    final box = await getTripBox();
    return box.values.where((trip) => 
      trip.startPoint.contains(start) && trip.endPoint.contains(end)
    ).toList(); // تم التعديل هنا لتطابق الأسماء الجديدة
  }

  // حذف رحلة
  static Future<void> deleteTrip(int index) async {
    final box = await getTripBox();
    await box.deleteAt(index);
  }
}