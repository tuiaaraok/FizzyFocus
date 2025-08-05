import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
part 'progress_model.g.dart';

@HiveType(typeId: 1)
class ProgressModel {
  @HiveField(0)
  String name;
  @HiveField(1)
  List<String> productName;
  @HiveField(2)
  String temperature;
  @HiveField(3)
  String humidity;
  @HiveField(4)
  String fermentationTime;
  @HiveField(5)
  String description;
  @HiveField(6)
  Uint8List image;
  @HiveField(7)
  DateTime time;
  ProgressModel({
    required this.name,
    required this.productName,
    required this.temperature,
    required this.humidity,
    required this.fermentationTime,
    required this.description,
    required this.image,
    required this.time,
  });
}
