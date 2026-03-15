import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductDetailScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Navigator ile gönderdiğimiz ürünü burada yakalıyoruz [cite: 167]
    final Product product = ModalRoute.of(context)!.settings.arguments as Product;

    return Scaffold(
      appBar: AppBar(
        title: Text(product.name), // Ürün ismini başlığa koyuyoruz [cite: 211]
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(product.imageUrl, fit: BoxFit.cover, width: double.infinity), // Ürün görseli [cite: 172]
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.name, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text('\$${product.price}', style: TextStyle(fontSize: 20, color: Colors.blue, fontWeight: FontWeight.bold)),
                  SizedBox(height: 16),
                  Text('Description', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text(product.description, style: TextStyle(fontSize: 16)), // Ürün açıklaması [cite: 211]
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          onPressed: () {
            // Sepet simülasyonu için [cite: 179]
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('${product.name} sepete eklendi!')),
            );
          },
          child: Text('Add to Cart'),
          style: ElevatedButton.styleFrom(minimumSize: Size(double.infinity, 50)),
        ),
      ),
    );
  }
}