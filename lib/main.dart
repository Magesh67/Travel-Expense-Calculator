
import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Travel Expense Calculator',

      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF176B58),
        scaffoldBackgroundColor: const Color(0xFFF5F7FB),
      ),

      home: const HomeScreen(),
    );
  }
}
