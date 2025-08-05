import 'package:fermentation/main.dart';
import 'package:fermentation/pages/monitoring_conditions_page.dart';
import 'package:fermentation/pages/process_history_page.dart';
import 'package:fermentation/pages/setting_page.dart';
import 'package:fermentation/them_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return Scaffold(
      body: Container(
        padding: EdgeInsets.only(top: MediaQuery.paddingOf(context).top),
        alignment: Alignment.topCenter,
        child: Column(
          children: [
            Image.asset("assets/setting.png", width: 335.w, height: 239.h),
            SizedBox(height: 69.h),
            SizedBox(
              height: 259.h,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SettingElement(
                    accentColor: themeProvider.orangeColor,
                    title: "Monitoring conditions",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder:
                              (BuildContext context) =>
                                  const MonitoringConditionsPage(),
                        ),
                      );
                    },
                    height: 73.h,
                  ),
                  SettingElement(
                    accentColor: themeProvider.orangeColor,
                    title: "Process history",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder:
                              (BuildContext context) =>
                                  const ProcessHistoryPage(),
                        ),
                      );
                    },
                    height: 73.h,
                  ),
                  SettingElement(
                    accentColor: themeProvider.orangeColor,
                    title: "Settings",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder:
                              (BuildContext context) => const SettingPage(),
                        ),
                      );
                    },
                    height: 73.h,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
