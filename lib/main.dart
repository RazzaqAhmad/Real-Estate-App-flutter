import 'package:flutter/material.dart';
import 'package:real_estate_app/features/auth/presentation/screens/home_hub_screens/splash_screen.dart';

void main() {
  runApp(const RealEstateApp());
}

//
class RealEstateApp extends StatelessWidget {
  const RealEstateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Real Estate Super-App',

      home: const SplashScreen(),
    );
  }
}
