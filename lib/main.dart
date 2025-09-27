import 'package:flutter/material.dart';
import 'pages_home.dart';

void main() {
  runApp(const SJFApp());
}

class SJFApp extends StatelessWidget {
  const SJFApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Shortest Job First',
      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.pink,
        scaffoldBackgroundColor: const Color(0xFFFFF5FA),
        fontFamily: 'Helvetica',
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
        ),
      ),
      home: const SJFHome(),
    );
  }
}
