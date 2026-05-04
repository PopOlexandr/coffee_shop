import 'package:flutter/material.dart';

import '../widgets/bundled_image.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0C0F14),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(50),
              child: const BundledImage(
                'assets/images/user.png',
                width: 100,
                height: 100,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),
            const Text("Sasha Pop", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const Text("sasha@example.com", style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}