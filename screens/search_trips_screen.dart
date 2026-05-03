import 'package:flutter/material.dart';
import 'trip_details_screen.dart'; 

class SearchTripsScreen extends StatelessWidget {
  const SearchTripsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // قائمة البيانات للرحلات
    final List<Map<String, String>> trips = [
      {"route": "شبين الكوم ⬅️ المنصورة", "driver": "محمد حمادة", "price": "70ج"},
      {"route": "اكتوبر ⬅️ الفيوم", "driver": "محمد حسين ", "price": "100ج"},
      {"route": "الشيخ مسعود ⬅️ اكتوبر", "driver": "هشام ايمن ", "price": "140ج"},
      {"route": "المنصورة ⬅️ القاهرة", "driver": "محمود حجاج", "price": "70ج"},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('ابحث عن وجهتك'),
        backgroundColor: Colors.green,
        centerTitle: true,
      ),
      body: Column(
        children: [
          // حقل البحث
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              textAlign: TextAlign.right,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search, color: Colors.green),
                hintText: 'إلى أين تريد الذهاب؟',
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          // قائمة الرحلات
          Expanded(
            child: ListView.builder(
              itemCount: trips.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundImage: NetworkImage(
                        'https://cdn-icons-png.flaticon.com/512/3135/3135715.png',
                      ),
                    ),
                    title: Text(
                      trips[index]['route']!,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      'السائق: ${trips[index]['driver']} | ${trips[index]['price']}',
                    ),
                    trailing: const Icon(Icons.chevron_right, color: Colors.green),
                    
                    onTap: () {
                      // ✅ حل مؤقت - صفحة تجريبية بدلاً من TripDetailsScreen
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Scaffold(
                            appBar: AppBar(
                              title: Text(trips[index]['route']!),
                              backgroundColor: Colors.green,
                            ),
                            body: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('السائق: ${trips[index]['driver']}', 
                                       style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                                  const SizedBox(height: 10),
                                  Text('السعر: ${trips[index]['price']}', 
                                       style: const TextStyle(fontSize: 16, color: Colors.green)),
                                  const SizedBox(height: 20),
                                  ElevatedButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: const Text('حجز الرحلة'),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.green,
                                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}