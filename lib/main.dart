import 'package:flutter/material.dart';
import 'screens/onboarding_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // AI-ASSISTED: Global State for Dark Mode
  bool isDarkMode = false;

  void toggleTheme() {
    setState(() {
      isDarkMode = !isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Workout Routine',
      debugShowCheckedModeBanner: false,
      // AI-ASSISTED: Theme Setup
      theme: isDarkMode 
        ? ThemeData.dark().copyWith(
            primaryColor: Colors.orange,
            colorScheme: const ColorScheme.dark(secondary: Colors.orangeAccent),
          ) 
        : ThemeData.light().copyWith(
            primaryColor: Colors.orange,
            colorScheme: const ColorScheme.light(secondary: Colors.orangeAccent),
          ),
      // ส่งฟังก์ชัน toggleTheme ไปให้หน้าลูกๆ ใช้งาน
      home: OnboardingScreen(toggleTheme: toggleTheme, isDarkMode: isDarkMode),
    );
  }
}