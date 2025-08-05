import 'dart:developer';

import 'package:fermentation/firebase_options.dart';
import 'package:fermentation/hive/hive_boxes.dart';
import 'package:fermentation/hive/model/monitoring_conditions_model.dart';
import 'package:fermentation/hive/model/progress_model.dart';

import 'package:fermentation/pages/home_page.dart';
import 'package:fermentation/them_provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await Hive.initFlutter(); // Инициализация Hive
  await Hive.openBox("Settings");

  await Hive.openBox("privacyLink");
  Hive.registerAdapter(MonitoringConditionsModelAdapter());
  Hive.registerAdapter(ProgressModelAdapter());

  await Hive.openBox<MonitoringConditionsModel>(
    HiveBoxes.monitoringConditionsModel,
  );
  await Hive.openBox<ProgressModel>(HiveBoxes.progressModel);

  await _initializeRemoteConfig().then((onValue) {
    runApp(MyApp(link: onValue));
  });
}

Future<String> _initializeRemoteConfig() async {
  final remoteConfig = FirebaseRemoteConfig.instance;

  String link = '';

  if (Hive.box("privacyLink").isEmpty) {
    await remoteConfig.setConfigSettings(
      RemoteConfigSettings(
        fetchTimeout: const Duration(minutes: 1),
        minimumFetchInterval: const Duration(minutes: 1),
      ),
    );

    try {
      await remoteConfig.fetchAndActivate();
      link = remoteConfig.getString("link");
    } catch (e) {
      log("Failed to fetch remote config: $e");
    }
  } else {
    if (Hive.box("privacyLink").get('link').contains("showAgreebutton")) {
      await remoteConfig.setConfigSettings(
        RemoteConfigSettings(
          fetchTimeout: const Duration(minutes: 1),
          minimumFetchInterval: const Duration(minutes: 1),
        ),
      );

      try {
        await remoteConfig.fetchAndActivate().whenComplete(() {
          link = remoteConfig.getString("link");

          if (!link.contains("showAgreebutton") && link.isNotEmpty) {
            Hive.box("privacyLink").put('link', link);
          }
        });
      } catch (e) {
        log("Failed to fetch remote config: $e");
      }
    } else {
      link = Hive.box("privacyLink").get('link');
    }
  }

  return link == ""
      ? "https://telegra.ph/FizzyFocus-Ferment-Sphere---Privacy-Policy-08-04?showAgreebutton"
      : link;
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.link});
  final String link;

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(402, 874),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return ValueListenableBuilder<Box>(
          valueListenable: Hive.box('Settings').listenable(),
          builder: (context, box, _) {
            return ChangeNotifierProvider(
              create: (_) => ThemeProvider(box),
              child: Consumer<ThemeProvider>(
                builder: (context, provider, _) {
                  return MaterialApp(
                    title: 'Flutter Demo',
                    debugShowCheckedModeBanner: false,

                    // onGenerateRoute: NavigationApp.generateRoute,
                    theme: ThemeData(
                      scaffoldBackgroundColor: provider.backgroundColor,
                      appBarTheme: const AppBarTheme(
                        backgroundColor: Colors.transparent,
                        systemOverlayStyle: SystemUiOverlayStyle.dark,
                      ),
                    ),
                    darkTheme: ThemeData(
                      scaffoldBackgroundColor: provider.backgroundColor,
                      brightness: Brightness.dark,
                    ),
                    themeMode:
                        provider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
                    home:
                        Hive.box("privacyLink").isEmpty
                            ? WebViewScreen(link: link)
                            : Hive.box(
                              "privacyLink",
                            ).get('link').contains("showAgreebutton")
                            ? const HomePage()
                            : WebViewScreen(link: link),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}

// ignore: must_be_immutable
class AppBarWidget extends StatelessWidget {
  AppBarWidget({super.key, required this.title});
  String title;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 338.w,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(Icons.arrow_back, size: 24.w),
          ),
          Text(
            title,
            style: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 24.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(width: 24.w),
        ],
      ),
    );
  }
}

class SettingElement extends StatelessWidget {
  final String title;
  final VoidCallback onTap; // Prefer VoidCallback for void functions
  final double height;
  final Color accentColor;
  final bool isValid;
  const SettingElement({
    super.key,
    required this.title,
    required this.onTap,
    this.height = 63,
    this.isValid = true,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height * 1.w,
        width: 335.w,
        decoration: BoxDecoration(
          color: isValid ? accentColor : accentColor.withValues(alpha: 0.6),
          borderRadius: BorderRadius.all(Radius.circular(16.r)),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              fontFamily: 'Helvetica',
              fontSize: 24.sp,
              fontWeight: FontWeight.w500,
              color: context.watch<ThemeProvider>().textContainerColor,
            ),
          ),
        ),
      ),
    );
  }
}

class WebViewScreen extends StatefulWidget {
  const WebViewScreen({super.key, required this.link});
  final String link;

  @override
  State<WebViewScreen> createState() {
    return _WebViewScreenState();
  }
}

class _WebViewScreenState extends State<WebViewScreen> {
  bool loadAgree = false;
  WebViewController controller = WebViewController();
  final remoteConfig = FirebaseRemoteConfig.instance;

  @override
  void initState() {
    super.initState();

    _initializeWebView(widget.link); // Initialize WebViewController
  }

  void _initializeWebView(String url) {
    controller =
        WebViewController()
          ..setJavaScriptMode(JavaScriptMode.unrestricted)
          ..setNavigationDelegate(
            NavigationDelegate(
              onProgress: (int progress) {
                if (progress == 100) {
                  loadAgree = true;
                  setState(() {});
                }
              },
              onPageStarted: (String url) {},
              onPageFinished: (String url) {},
              onHttpError: (HttpResponseError error) {},
              onWebResourceError: (WebResourceError error) {},
              onNavigationRequest: (NavigationRequest request) {
                if (request.url.startsWith('https://www.youtube.com/')) {
                  return NavigationDecision.prevent;
                }
                return NavigationDecision.navigate;
              },
            ),
          )
          ..loadRequest(Uri.parse(url));
    setState(() {}); // Optional, if you want to trigger a rebuild elsewhere
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.only(top: MediaQuery.paddingOf(context).top),
        child: Stack(
          children: [
            WebViewWidget(controller: controller),
            if (loadAgree) ...[
              if (widget.link.contains("showAgreebutton")) ...[
                GestureDetector(
                  onTap: () async {
                    await Hive.openBox('privacyLink').then((box) {
                      box.put('link', widget.link);
                      Navigator.push(
                        // ignore: use_build_context_synchronously
                        context,
                        MaterialPageRoute(
                          builder: (BuildContext context) => const HomePage(),
                        ),
                      );
                    });
                  },
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 20),
                      child: Container(
                        width: 200,
                        height: 60,
                        color: Colors.amber,
                        child: const Center(child: Text("AGREE")),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }
}
