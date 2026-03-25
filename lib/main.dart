// lib/main.dart
import 'package:flutter/material.dart';
import 'pages/login_page.dart';

// Local variables to simulate backend authentication
String? globalRegisteredEmail;
String? globalRegisteredPassword;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FinanTrack',
      theme: ThemeData(
        fontFamily: 'Serif',
        primarySwatch: Colors.blue,
      ),
      home: const LoginPage(),
    );
  }
}