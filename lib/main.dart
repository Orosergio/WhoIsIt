import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const QinCalculatorApp());
}

class QinCalculatorApp extends StatelessWidget {
  const QinCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Qin Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'SF Pro Display', // Trying for iOS look, fallback to default
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
