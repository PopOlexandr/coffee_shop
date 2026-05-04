import 'package:flutter/material.dart';

import '../widgets/bundled_image.dart';
import 'success_screen.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0C0F14),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Order",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Перемикач Deliver / Pick Up
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: const Color(0xFF141921),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFC67C4E),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text("Deliver",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold)),
                    ),
                  ),
                  const Expanded(
                    child: Text("Pick Up",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // Адреса доставки
            const Text("Delivery Address",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            const Text("Jl. Kp. Baru No. 25",
                style: TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold)),
            const Text("Bintaro, Tangerang Selatan, Banten",
                style: TextStyle(color: Colors.grey, fontSize: 14)),
            const SizedBox(height: 15),
            Row(
              children: [
                OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.edit, size: 16, color: Colors.white),
                  label: const Text("Edit Address",
                      style: TextStyle(color: Colors.white)),
                  style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.grey)),
                ),
                const SizedBox(width: 10),
                OutlinedButton.icon(
                  onPressed: () {},
                  icon:
                      const Icon(Icons.note_add, size: 16, color: Colors.white),
                  label: const Text("Add Note",
                      style: TextStyle(color: Colors.white)),
                  style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.grey)),
                ),
              ],
            ),
            const Divider(color: Colors.grey, height: 40),

            // Список товарів (приклад одного)
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: const BundledImage(
                    'assets/images/coffee_1.png',
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 15),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Cappuccino",
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16)),
                    Text("With Oat Milk",
                        style: TextStyle(color: Colors.grey, fontSize: 12)),
                  ],
                ),
                const Spacer(),
                const Row(
                  children: [
                    Icon(Icons.remove_circle_outline, color: Colors.grey),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Text("1",
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold)),
                    ),
                    Icon(Icons.add_circle_outline, color: Colors.white),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 30),

            // Підсумок ціни
            const Text("Payment Summary",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            _priceRow("Price", "\$ 4.53"),
            _priceRow("Delivery Fee", "\$ 1.00"),
            const Divider(color: Colors.grey, height: 30),
            _priceRow("Total Payment", "\$ 5.53", isTotal: true),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(25.0),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFC67C4E),
              minimumSize: const Size(double.infinity, 60),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (BuildContext context) => const SuccessScreen(),
                ),
              );
            },
            child: const Text(
              "Order Now",
              style: TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                  fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }

  Widget _priceRow(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: TextStyle(
                  color: isTotal ? Colors.white : Colors.grey,
                  fontSize: isTotal ? 16 : 14)),
          Text(value,
              style: TextStyle(
                  color: isTotal ? const Color(0xFFC67C4E) : Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: isTotal ? 18 : 14)),
        ],
      ),
    );
  }
}
