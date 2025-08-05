import 'dart:math';

import 'package:fermentation/hive/hive_boxes.dart';
import 'package:fermentation/hive/model/monitoring_conditions_model.dart';
import 'package:fermentation/main.dart';
import 'package:fermentation/them_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:keyboard_actions/keyboard_actions.dart';
import 'package:provider/provider.dart';

class MonitoringConditionsPage extends StatefulWidget {
  const MonitoringConditionsPage({super.key});

  @override
  State<MonitoringConditionsPage> createState() =>
      _MonitoringConditionsPageState();
}

class _MonitoringConditionsPageState extends State<MonitoringConditionsPage>
    with WidgetsBindingObserver {
  TextEditingController temperatureController = TextEditingController();
  TextEditingController humidityController = TextEditingController();
  String currentTemperature = '˚C';
  String currentHumidity = '%';
  FocusNode temperatureNode = FocusNode();
  FocusNode humidityNode = FocusNode();
  double bottomInset = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    // Add listeners to focus nodes to handle tap outside

    humidityController.text = '%'; // Инициализируем с символом
    humidityController.addListener(_formatHumidity);
    temperatureController.text = '˚C'; // Инициализируем с символом
    temperatureController.addListener(_formatTemperature);

    currentHumidity =
        Hive.box<MonitoringConditionsModel>(
          HiveBoxes.monitoringConditionsModel,
        ).get("MonitoringConditionsModel")?.humidity ??
        '%';
    currentTemperature =
        Hive.box<MonitoringConditionsModel>(
          HiveBoxes.monitoringConditionsModel,
        ).get("MonitoringConditionsModel")?.temperature ??
        '˚C';
  }

  // Обновляем текст с одним '%' в конце
  void _formatTemperature() {
    final text = temperatureController.text;

    // Если текст уже заканчивается на '%', ничего не делаем
    if (text.endsWith('˚C') && text.length > 1) return;

    // Удаляем все '%' из текста
    final cleanText = text.replaceAll(RegExp('˚C'), '');

    // Сохраняем позицию курсора
    final cursorPosition = humidityController.selection.baseOffset;

    humidityController.value = humidityController.value.copyWith(
      text: '$cleanText%',
      selection: TextSelection.collapsed(
        offset: min(cursorPosition, cleanText.length),
      ),
    );
  }

  void _formatHumidity() {
    final text = humidityController.text;

    // Если текст уже заканчивается на '%', ничего не делаем
    if (text.endsWith('%') && text.length > 1) return;

    // Удаляем все '%' из текста
    final cleanText = text.replaceAll(RegExp('%'), '');

    // Сохраняем позицию курсора
    final cursorPosition = humidityController.selection.baseOffset;

    humidityController.value = humidityController.value.copyWith(
      text: '$cleanText%',
      selection: TextSelection.collapsed(
        offset: min(cursorPosition, cleanText.length),
      ),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    temperatureNode.dispose();
    humidityNode.dispose();
    super.dispose();
  }

  @override
  void didChangeMetrics() {
    setState(() {
      bottomInset = MediaQuery.of(context).viewInsets.bottom;
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraint) {
            return KeyboardActions(
              config: KeyboardActionsConfig(
                keyboardActionsPlatform: KeyboardActionsPlatform.ALL,
                nextFocus: false,
                actions: [
                  KeyboardActionsItem(focusNode: temperatureNode),
                  KeyboardActionsItem(focusNode: humidityNode),
                ],
              ),
              child: Container(
                alignment: Alignment.topCenter,
                width: double.infinity,
                child: SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraint.maxHeight,
                    ),
                    child: IntrinsicHeight(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppBarWidget(title: "Monitoring conditions"),
                          SizedBox(height: 32.h),
                          SizedBox(
                            width: 338.w,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Current conditions",
                                  style: TextStyle(
                                    fontFamily: 'Helvetica',
                                    fontSize: 18.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                SizedBox(height: 10.h),
                                Container(
                                  width: 338.w,
                                  height: 130.h,
                                  decoration: BoxDecoration(
                                    color: themeProvider.containerColor,
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(18.r),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Container(
                                        width: 138.w,
                                        height: 98.h,
                                        decoration: BoxDecoration(
                                          color: themeProvider.yellowColor,
                                          borderRadius: BorderRadius.all(
                                            Radius.circular(16.r),
                                          ),
                                        ),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              currentTemperature,
                                              style: TextStyle(
                                                fontFamily: 'Helvetica',
                                                fontSize: 36.sp,
                                                fontWeight: FontWeight.w500,
                                                color:
                                                    themeProvider
                                                        .containerColor,
                                              ),
                                            ),
                                            Text(
                                              "Temperature",
                                              style: TextStyle(
                                                fontFamily: 'Helvetica',
                                                fontSize: 18.sp,
                                                fontWeight: FontWeight.w500,
                                                color:
                                                    themeProvider
                                                        .containerColor,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(width: 20.w),
                                      Container(
                                        width: 138.w,
                                        height: 98.h,
                                        decoration: BoxDecoration(
                                          color: themeProvider.blueColor,
                                          borderRadius: BorderRadius.all(
                                            Radius.circular(16.r),
                                          ),
                                        ),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              currentHumidity,
                                              style: TextStyle(
                                                fontFamily: 'Helvetica',
                                                fontSize: 36.sp,
                                                fontWeight: FontWeight.w500,
                                                color:
                                                    themeProvider
                                                        .containerColor,
                                              ),
                                            ),
                                            Text(
                                              "Humidity",
                                              style: TextStyle(
                                                fontFamily: 'Helvetica',
                                                fontSize: 18.sp,
                                                fontWeight: FontWeight.w500,
                                                color:
                                                    themeProvider
                                                        .containerColor,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 43.h),
                          SizedBox(
                            width: 338.w,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "New current conditions",
                                  style: TextStyle(
                                    fontFamily: 'Helvetica',
                                    fontSize: 18.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                SizedBox(height: 10.h),
                                Container(
                                  width: 338.w,
                                  height: 130.h,
                                  decoration: BoxDecoration(
                                    color: themeProvider.containerColor,
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(18.r),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      // Temperature Input
                                      GestureDetector(
                                        onTap: () {
                                          temperatureNode.requestFocus();
                                        },
                                        child: Container(
                                          width: 138.w,
                                          height: 98.h,
                                          decoration: BoxDecoration(
                                            color: themeProvider.yellowColor,
                                            borderRadius: BorderRadius.all(
                                              Radius.circular(16.r),
                                            ),
                                          ),
                                          child: Column(
                                            children: [
                                              Flexible(
                                                child: TextField(
                                                  controller:
                                                      temperatureController,
                                                  focusNode: temperatureNode,
                                                  decoration: InputDecoration(
                                                    isDense: true,
                                                    border: InputBorder.none,
                                                    focusedBorder:
                                                        InputBorder.none,
                                                    contentPadding:
                                                        EdgeInsets.zero,
                                                  ),
                                                  keyboardType:
                                                      TextInputType.numberWithOptions(
                                                        decimal: true,
                                                      ),
                                                  textAlign: TextAlign.center,
                                                  cursorColor: Color(
                                                    0xFFEF761B,
                                                  ),
                                                  style: TextStyle(
                                                    fontFamily: 'Helvetica',
                                                    fontSize: 36.sp,
                                                    fontWeight: FontWeight.w500,
                                                    color:
                                                        themeProvider
                                                            .containerColor,
                                                  ),
                                                ),
                                              ),
                                              Text(
                                                "Temperature",
                                                style: TextStyle(
                                                  fontFamily: 'Helvetica',
                                                  fontSize: 18.sp,
                                                  fontWeight: FontWeight.w500,
                                                  color:
                                                      themeProvider
                                                          .containerColor,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 20.w),
                                      // Humidity Input
                                      GestureDetector(
                                        onTap: () {
                                          humidityNode.requestFocus();
                                        },
                                        child: Container(
                                          width: 138.w,
                                          height: 98.h,
                                          decoration: BoxDecoration(
                                            color: themeProvider.blueColor,
                                            borderRadius: BorderRadius.all(
                                              Radius.circular(16.r),
                                            ),
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              TextField(
                                                controller: humidityController,
                                                focusNode: humidityNode,

                                                decoration: InputDecoration(
                                                  isDense:
                                                      true, // Уменьшает внутренние отступы
                                                  contentPadding: EdgeInsets.only(
                                                    right: 4.w,
                                                  ), // Минимальный отступ справа
                                                  border: InputBorder.none,
                                                  focusedBorder:
                                                      InputBorder.none,
                                                ),
                                                keyboardType:
                                                    TextInputType.number,
                                                textAlign: TextAlign.center,
                                                cursorColor: Color(0xFF0095F6),
                                                style: TextStyle(
                                                  fontFamily: 'Helvetica',
                                                  fontSize: 36.sp,
                                                  fontWeight: FontWeight.w500,
                                                  color:
                                                      themeProvider
                                                          .containerColor,
                                                ),
                                              ),
                                              Text(
                                                "Humidity",
                                                style: TextStyle(
                                                  fontFamily: 'Helvetica',
                                                  fontSize: 18.sp,
                                                  fontWeight: FontWeight.w500,
                                                  color:
                                                      themeProvider
                                                          .containerColor,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Spacer(),
                          Padding(
                            padding: EdgeInsets.only(top: bottomInset),
                            child: SettingElement(
                              accentColor: themeProvider.orangeColor,
                              title: 'Apply',
                              onTap: () {
                                if (temperatureController.text.isNotEmpty &&
                                    humidityController.text.isNotEmpty) {
                                  Hive.box<MonitoringConditionsModel>(
                                    HiveBoxes.monitoringConditionsModel,
                                  ).put(
                                    "MonitoringConditionsModel",
                                    MonitoringConditionsModel(
                                      humidity: humidityController.text,
                                      temperature: temperatureController.text,
                                    ),
                                  );
                                  Navigator.pop(context);
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
