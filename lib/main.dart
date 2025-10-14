import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() => runApp(const ChecsApp());

class ChecsApp extends StatelessWidget {
  const ChecsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}
