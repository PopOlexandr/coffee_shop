import 'package:flutter/material.dart';

import '../widgets/bundled_image.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0C0F14),
      appBar: AppBar(backgroundColor: Colors.transparent, title: const Text("Your Cart")),
      body: const ListTile(
        leading: BundledImage(
          'assets/images/coffee_1.png',
          width: 50,
          height: 50,
          fit: BoxFit.cover,
        ),
        title: Text('Cappuccino'),
        subtitle: Text('\$ 4.50'),
        trailing: Icon(Icons.delete, color: Colors.red),
      ),
    );
  }
}