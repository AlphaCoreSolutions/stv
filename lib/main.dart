// lib/main.dart
import 'package:flutter/material.dart';
import 'package:stv/src/ui/about_screen.dart';
import 'package:stv/src/ui/advertise_screen.dart';
import 'package:stv/src/ui/app_root.dart';
import 'package:stv/src/ui/contact_screen.dart';
import 'package:stv/src/ui/privacy_policy_screen.dart';
import 'src/ui/splash_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'STV App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.deepPurple),
      ),
      // We start on the SplashScreen; it will pushReplacement to '/home'
      initialRoute: '/',
      routes: {
        '/': (_) => const SplashScreen(),
        '/home': (_) => const RootScreen(),
        '/privacy': (_) => const PrivacyPolicyScreen(),
        '/contact': (_) => const ContactScreen(),
        '/about': (_) => const AboutScreen(),
        '/advertise': (_) => const AdvertiseScreen(),
      },
    );
  }
}
