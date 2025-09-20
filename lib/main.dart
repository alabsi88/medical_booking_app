import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:medical_booking_app/firebase_options.dart';
import 'package:medical_booking_app/screens/admin_screen.dart';
import 'package:medical_booking_app/screens/auth/v_login.dart';
import 'package:medical_booking_app/screens/booking_screen2.dart';
import 'package:medical_booking_app/screens/home_screen.dart';
import 'package:medical_booking_app/screens/v_home_page.dart';
import 'constants/colors.dart';
import 'screens/auth/forgot_password_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/signup_screen.dart';
import 'screens/medication_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/search_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'حجز العيادات',
      theme: ThemeData(
        primaryColor: AppColors.primary,
        scaffoldBackgroundColor: AppColors.background,
        fontFamily: 'Tajawal',
      ),
      home: LoginScreen(),
      routes: {
        '/login': (context) => LoginScreen(),
        '/signup': (context) => SignupScreen(),
        '/forgot-password': (context) => ForgotPasswordScreen(),
        '/home': (context) => HomePage(),
        '/search': (context) => SearchScreen(),
        '/medication': (context) => MedicationScreen(),
        // '/profile': (context) => ProfileScreen(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}

// git add pubspec.yaml
// git add lib/
// git add assets/
// git add android/app/src/main/... # فقط ملفات المصدر الضرورية
// git add README.md
