import 'package:flutter/material.dart';
import 'screens/homestay_list_screen.dart';

void main() {
  runApp(const Homestay2UApp());
}

class Homestay2UApp extends StatelessWidget {
  const Homestay2UApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Homestay2U Malaysia',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2E7D32)),
        useMaterial3: true,
      ),
      home: const HomestayListScreen(),
    );
  }
}
