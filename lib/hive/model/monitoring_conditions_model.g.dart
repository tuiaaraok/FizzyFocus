// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'monitoring_conditions_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MonitoringConditionsModelAdapter
    extends TypeAdapter<MonitoringConditionsModel> {
  @override
  final int typeId = 2;

  @override
  MonitoringConditionsModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MonitoringConditionsModel(
      temperature: fields[0] as String,
      humidity: fields[1] as String,
    );
  }

  @override
  void write(BinaryWriter writer, MonitoringConditionsModel obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.temperature)
      ..writeByte(1)
      ..write(obj.humidity);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MonitoringConditionsModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
