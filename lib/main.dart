import 'package:flutter/material.dart';
import 'screens/discover_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Katalog',
      debugShowCheckedModeBanner: false,
      home: DiscoverScreen(), // Uygulama direkt Discover sayfasından başlayacak
    );
  }
}