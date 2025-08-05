import 'package:hive_flutter/hive_flutter.dart';
part 'monitoring_conditions_model.g.dart';

@HiveType(typeId: 2)
class MonitoringConditionsModel {
  @HiveField(0)
  String temperature;
  @HiveField(1)
  String humidity;
  MonitoringConditionsModel({
    required this.temperature,
    required this.humidity,
  });
}
