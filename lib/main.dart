import 'package:flutter/material.dart';
import 'package:healthcare/ui/screens/home/home_screen.dart';
import 'package:healthcare/ui/screens/notification/notification_screen.dart';
import 'package:healthcare/ui/screens/pharmacy/pharmacy_screen.dart';
import 'package:healthcare/ui/screens/profile/profile_screen.dart';
import 'package:healthcare/ui/screens/registration/registration_screen.dart';
import 'package:healthcare/ui/screens/reports/reports_screen.dart';
import 'package:healthcare/ui/screens/sign_in/sign_in_screen.dart';
import 'package:healthcare/ui/screens/splash/splash_screen.dart';
import 'package:healthcare/ui/screens/top_doctors/top_doctors_screen.dart';
import 'package:healthcare/ui/theme/app_text_styles.dart';

void main() {
  runApp(const HealthcareApp());
}

class HealthcareApp extends StatelessWidget {
  const HealthcareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Healthcare',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF3F82F6)),
        fontFamily: AppTextStyles.fontFamily,
        useMaterial3: true,
      ),
      routes: {
        '/home': (context) => const HomeScreen(),
        '/notification': (context) => const NotificationScreen(),
        '/pharmacy': (context) => const PharmacyScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/reports': (context) => const ReportsScreen(),
        '/sign-in': (context) => const SignInScreen(),
        '/sign-up': (context) => const RegistrationScreen(),
        '/top-doctors': (context) => const TopDoctorsScreen(),
      },
      home: const SplashScreen(),
    );
  }
}
