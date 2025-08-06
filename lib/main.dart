import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const EventQApp());
}

class EventQApp extends StatelessWidget {
  const EventQApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EventQ',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple,
      ),
      home: const LoginScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
