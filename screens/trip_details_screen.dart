import 'package:flutter/material.dart';
import '../models/trip_model.dart';

class TripDetailsScreen extends StatelessWidget {
  final Trip trip;
  final VoidCallback onTripUpdated;

  const TripDetailsScreen({
    super.key,
    required this.trip,
    required this.onTripUpdated,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('تفاصيل الرحلة')),
      body: Column(
        children: [
          Card(
            margin: const EdgeInsets.all(15),
            elevation: 5,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: ListTile(
              leading: const Icon(Icons.directions_car, color: Colors.green, size: 40),
              // التعديل في سطر العنوان (Title)
title: Text('${trip.startPoint} ⬅️ ${trip.endPoint}', 
  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              subtitle: Text('السعر: ${trip.pricePerSeat} جنيه'),
            ),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(20),
            child: SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton.icon(
                // تم التغيير من Icons.seat إلى Icons.event_seat لحل الخطأ
                icon: const Icon(Icons.event_seat), 
                label: const Text('احجز مقعدك الآن', style: TextStyle(fontSize: 20)),
                onPressed: () {},
              ),
            ),
          ),
        ],
      ),
    );
  }
}