import 'package:bmi_pro/src/controller/ad_controller.dart';
import 'package:bmi_pro/src/controller/bmi_controller.dart';
import 'package:bmi_pro/src/controller/settings_controller.dart';
import 'package:bmi_pro/src/screen/home_screen.dart';
import 'package:bmi_pro/src/screen/settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  MobileAds.instance.initialize();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => BmiController(),
          child: const HomeScreen(),
        ),
        ChangeNotifierProvider(
          create: (context) => AdController(),
          child: const HomeScreen(),
        ),
        ChangeNotifierProvider(
          create: (context) => SettingsController(),
          child: const SettingsScreen(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BMI Pro',
      darkTheme: ThemeData.light(),
      theme: ThemeData(fontFamily: 'exo2'),
      debugShowCheckedModeBanner: false,
      initialRoute: '/HomeScreen',
      routes: {
        '/SettingsScreen': (BuildContext context) => const SettingsScreen(),
        '/HomeScreen': (BuildContext context) => const HomeScreen(),
      },
    );
  }
}
