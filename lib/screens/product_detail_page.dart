import 'package:flutter/material.dart';
import '../models/shirt.dart';

class ProductDetailPage extends StatelessWidget {
  final Shirt shirt;
  const ProductDetailPage({super.key, required this.shirt});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.orange.shade200,
        title: const Align(
          alignment: Alignment.centerRight,
          child: Text(
            "รายละเอียดสินค้า",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              color: Colors.black,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  children: [
                    const Text("ด้านหน้า", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Image.network(shirt.imageUrl, width: 150, height: 200, fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => const Icon(Icons.image_not_supported, size: 100),
                    ),
                  ],
                ),
                const SizedBox(width: 20),
                Column(
                  children: [
                    const Text("ด้านหลัง", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Image.network(shirt.imageUrlBack, width: 150, height: 200, fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => const Icon(Icons.image_not_supported, size: 100),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text("แบรนด์: ${shirt.brand}", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text("ประเภท: ${shirt.type}", style: const TextStyle(fontSize: 16)),
            Text("ไซต์: ${shirt.size}", style: const TextStyle(fontSize: 16)),
            Text("รอบอก: ${shirt.chest}\"", style: const TextStyle(fontSize: 16)),
            Text("ราคา: ${shirt.price} บาท", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.red)),
            const SizedBox(height: 20),
            Row(
              children: [
                Image.network(shirt.logoUrl, width: 30, height: 30,
                  errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.store, size: 24, color: Colors.black),
                ),
                const SizedBox(width: 8),
                const Text("CET STORE 149", style: TextStyle(fontSize: 14, color: Colors.black)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
