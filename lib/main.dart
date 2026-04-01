import 'package:flutter/material.dart';

import 'screens/home_screen.dart';

void main() {
  runApp(const KarinaApp());
}

class KarinaApp extends StatelessWidget {
  const KarinaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE67E22),
          surface: const Color(0xFFF8F4EE),
        ),
        scaffoldBackgroundColor: const Color(0xFFF8F4EE),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
