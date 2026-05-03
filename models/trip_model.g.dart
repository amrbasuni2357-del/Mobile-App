// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trip_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TripAdapter extends TypeAdapter<Trip> {
  @override
  final int typeId = 0;

  @override
  Trip read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Trip(
      id: fields[0] as String,
      driverName: fields[1] as String,
      driverImage: fields[2] as String,
      driverRating: fields[3] as double,
      startPoint: fields[4] as String,
      endPoint: fields[5] as String,
      departureTime: fields[6] as String,
      pricePerSeat: fields[7] as int,
    );
  }

  @override
  void write(BinaryWriter writer, Trip obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.driverName)
      ..writeByte(2)
      ..write(obj.driverImage)
      ..writeByte(3)
      ..write(obj.driverRating)
      ..writeByte(4)
      ..write(obj.startPoint)
      ..writeByte(5)
      ..write(obj.endPoint)
      ..writeByte(6)
      ..write(obj.departureTime)
      ..writeByte(7)
      ..write(obj.pricePerSeat);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TripAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
