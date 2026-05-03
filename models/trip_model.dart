import 'package:hive/hive.dart';

part 'trip_model.g.dart';

@HiveType(typeId: 0)
class Trip extends HiveObject {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String driverName;
  @HiveField(2)
  final String driverImage;
  @HiveField(3)
  final double driverRating;
  @HiveField(4)
  final String startPoint; 
  @HiveField(5)
  final String endPoint;
  @HiveField(6)
  final String departureTime;
  @HiveField(7)
  final int pricePerSeat;

  Trip({
    required this.id,
    required this.driverName,
    required this.driverImage,
    required this.driverRating,
    required this.startPoint,
    required this.endPoint,
    required this.departureTime,
    required this.pricePerSeat,
  });
}