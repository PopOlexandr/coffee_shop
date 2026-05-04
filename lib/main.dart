import 'package:flutter/material.dart';

import 'screens/welcome_screens.dart';

void main() {
  runApp(const CoffeeShopApp());
}

class CoffeeShopApp extends StatelessWidget {
  const CoffeeShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Coffee Shop',
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFFC67C4E),
        fontFamily: 'Sora',
      ),
      home: const WelcomeScreen(),
    );
  }
}
