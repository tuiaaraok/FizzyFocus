import 'dart:developer';

import 'package:fermentation/main.dart';
import 'package:fermentation/them_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({super.key});

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> {
  bool isDark = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(top: MediaQuery.paddingOf(context).top),
        child: SizedBox(
          width: double.infinity,
          child: Column(
            children: [
              AppBarWidget(title: "Settings"),
              SizedBox(height: 57.h),
              Container(
                width: 338.w,
                height: 57.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(18.r)),
                  color: themeProvider.containerColor,
                ),
                padding: EdgeInsets.only(right: 15.w, left: 13.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Dark Mode",
                      style: TextStyle(
                        fontFamily: 'Helvetica',
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    AnimatedCustomSwitch(
                      onChanged:
                          (value) => setState(() {
                            themeProvider.toggleTheme();
                          }),
                      value: themeProvider.isDarkMode,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 85.h),
              SizedBox(
                height: 259.h,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SettingElement(
                      accentColor: themeProvider.orangeColor,
                      title: "Contact Us",
                      onTap: () async {
                        String? encodeQueryParameters(
                          Map<String, String> params,
                        ) {
                          return params.entries
                              .map(
                                (MapEntry<String, String> e) =>
                                    '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}',
                              )
                              .join('&');
                        }

                        // ···
                        final Uri emailLaunchUri = Uri(
                          scheme: 'mailto',
                          path: 'elanur.tezcankand6@icloud.com',
                          query: encodeQueryParameters(<String, String>{
                            '': '',
                          }),
                        );
                        try {
                          if (await canLaunchUrl(emailLaunchUri)) {
                            await launchUrl(emailLaunchUri);
                          } else {
                            throw Exception("Could not launch $emailLaunchUri");
                          }
                        } catch (e) {
                          log(
                            'Error launching email client: $e',
                          ); // Log the error
                        }
                      },
                      height: 73.h,
                    ),
                    SettingElement(
                      accentColor: themeProvider.orangeColor,
                      title: "Privacy Policy",
                      onTap: () async {
                        final Uri url = Uri.parse(
                          'https://docs.google.com/document/d/19TzbAniPVXa8yCxbtueUuL4RNvqRHCpBEU_9ktN7laI/mobilebasic',
                        );
                        if (!await launchUrl(url)) {
                          throw Exception('Could not launch $url');
                        }
                      },
                      height: 73.h,
                    ),
                    SettingElement(
                      accentColor: themeProvider.orangeColor,
                      title: "Rate Us",
                      onTap: () async {
                        InAppReview.instance.openStoreListing(
                          appStoreId: '6749519392',
                        );
                      },
                      height: 73.h,
                    ),
                  ],
                ),
              ),
              Spacer(),
              Image.asset("assets/setting.png", width: 335.w, height: 239.h),
            ],
          ),
        ),
      ),
    );
  }
}

class AnimatedCustomSwitch extends StatefulWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  final String activeBackgroundImage;
  final String inactiveBackgroundImage;
  final String activeThumbImage;
  final String inactiveThumbImage;

  const AnimatedCustomSwitch({
    super.key,
    required this.value,
    required this.onChanged,
    this.activeBackgroundImage = "assets/dark_tracker.png",
    this.inactiveBackgroundImage = "assets/light_tracker.png",
    this.activeThumbImage = "assets/indicator_dark.png",
    this.inactiveThumbImage = "assets/indicator_light.png",
  });

  @override
  // ignore: library_private_types_in_public_api
  _AnimatedCustomSwitchState createState() => _AnimatedCustomSwitchState();
}

class _AnimatedCustomSwitchState extends State<AnimatedCustomSwitch>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _positionAnimation;
  late Animation<double> _backgroundAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _positionAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _backgroundAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    if (widget.value) {
      _animationController.value = 1.0;
    }
  }

  @override
  void didUpdateWidget(AnimatedCustomSwitch oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value) {
      if (widget.value) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        widget.onChanged(!widget.value);
      },
      child: SizedBox(
        width: 46.w,
        height: 20.w,
        child: Stack(
          children: [
            // Background with cross-fade animation
            AnimatedBuilder(
              animation: _backgroundAnimation,
              builder: (context, child) {
                return Stack(
                  children: [
                    Opacity(
                      opacity: 1 - _backgroundAnimation.value,
                      child: Container(
                        width: 46.w,
                        height: 20.w,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.r),
                          image: DecorationImage(
                            image: AssetImage(widget.inactiveBackgroundImage),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    Opacity(
                      opacity: _backgroundAnimation.value,
                      child: Container(
                        width: 46.w,
                        height: 20.w,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.r),
                          image: DecorationImage(
                            image: AssetImage(widget.activeBackgroundImage),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
            // Thumb with position animation
            AnimatedBuilder(
              animation: _positionAnimation,
              builder: (context, child) {
                return Align(
                  alignment:
                      Alignment.lerp(
                        Alignment.centerLeft,
                        Alignment.centerRight,
                        _positionAnimation.value,
                      )!,
                  child: Container(
                    width: 16.w,
                    height: 16.h,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        image: AssetImage(
                          widget.value
                              ? widget.activeThumbImage
                              : widget.inactiveThumbImage,
                        ),
                        fit: BoxFit.cover,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.2),
                          blurRadius: 2,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
