import 'package:fermentation/hive/hive_boxes.dart';
import 'package:fermentation/hive/model/progress_model.dart';
import 'package:fermentation/main.dart';
import 'package:fermentation/pages/add_process_page.dart';
import 'package:fermentation/them_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class DetailPage extends StatefulWidget {
  DetailPage({super.key, required this.progressModel, required this.indexKey});
  ProgressModel progressModel;
  int indexKey;
  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return Scaffold(
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          child: SingleChildScrollView(
            child: Column(
              children: [
                AppBarWidget(title: widget.progressModel.name),
                SizedBox(height: 48.h),
                DatailWidget(
                  themeProvider: themeProvider,
                  widget: Text(
                    widget.progressModel.productName.join(', '),
                    style: TextStyle(
                      fontFamily: 'Helvetica',
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  title: 'Product',
                ),
                SizedBox(height: 14.h),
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
                          borderRadius: BorderRadius.all(Radius.circular(18.r)),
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
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "${widget.progressModel.temperature}˚C",
                                    style: TextStyle(
                                      fontFamily: 'Helvetica',
                                      fontSize: 36.sp,
                                      fontWeight: FontWeight.w500,
                                      color: themeProvider.containerColor,
                                    ),
                                  ),
                                  Text(
                                    "Temperature",
                                    style: TextStyle(
                                      fontFamily: 'Helvetica',
                                      fontSize: 18.sp,
                                      fontWeight: FontWeight.w500,
                                      color: themeProvider.containerColor,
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
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "${widget.progressModel.humidity}%",
                                    style: TextStyle(
                                      fontFamily: 'Helvetica',
                                      fontSize: 36.sp,
                                      fontWeight: FontWeight.w500,
                                      color: themeProvider.containerColor,
                                    ),
                                  ),
                                  Text(
                                    "Humidity",
                                    style: TextStyle(
                                      fontFamily: 'Helvetica',
                                      fontSize: 18.sp,
                                      fontWeight: FontWeight.w500,
                                      color: themeProvider.containerColor,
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
                SizedBox(height: 14.h),
                DatailWidget(
                  themeProvider: themeProvider,
                  widget: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.watch_later_outlined, size: 24.w),
                          SizedBox(width: 10.w),
                          Text(
                            "${widget.progressModel.fermentationTime} hours",
                            style: TextStyle(
                              fontFamily: 'Helvetica',
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        "${DateTime.now().difference(widget.progressModel.time).inHours} hour has passed",
                        style: TextStyle(
                          fontFamily: 'Helvetica',
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                  title: 'Fermentation time',
                ),
                SizedBox(height: 14.h),
                DatailWidget(
                  themeProvider: themeProvider,
                  widget: Text(
                    widget.progressModel.description,
                    style: TextStyle(
                      fontFamily: 'Helvetica',
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  title: 'Description',
                ),
                SizedBox(height: 64.h),
                SettingElement(
                  accentColor: themeProvider.orangeColor,
                  title: "Edit",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder:
                            (BuildContext context) => AddProcessPage(
                              progressModel: widget.progressModel,
                              indexKey: widget.indexKey,
                            ),
                      ),
                    );
                  },
                ),
                SizedBox(height: 14.h),
                SettingElement(
                  accentColor: themeProvider.redColor,
                  title: "Delete",
                  onTap: () {
                    Hive.box<ProgressModel>(
                      HiveBoxes.progressModel,
                    ).delete(widget.indexKey);
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ignore: must_be_immutable
class DatailWidget extends StatelessWidget {
  DatailWidget({
    super.key,
    required this.themeProvider,
    required this.widget,
    required this.title,
  });
  final String title;
  Widget widget;
  final ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 338.w,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 6.h),
          Container(
            width: 338.w,
            padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 18.h),
            decoration: BoxDecoration(
              color: themeProvider.containerColor,
              borderRadius: BorderRadius.all(Radius.circular(18.r)),
            ),
            child: widget,
          ),
        ],
      ),
    );
  }
}
