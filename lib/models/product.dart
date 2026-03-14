import 'dart:convert';
import 'package:flutter/services.dart';

class Product {
  final int id;
  final String name;
  final String subtitle;
  final String description;
  final double price;
  final String imageUrl;
  final Map<String, String> specs;

  Product({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.specs,
  });

  // Gün 4: JSON model sınıfı oluşturma (fromJson mantığı)
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      subtitle: json['subtitle'],
      description: json['description'],
      price: json['price'].toDouble(),
      imageUrl: json['imageUrl'],
      specs: Map<String, String>.from(json['specs']),
    );
  }
}

// Global sepet listesi (State simülasyonu)
List<Product> globalCart = [];

// Gün 4: Asset'ten veri okuma (Simülasyon)
Future<List<Product>> loadProducts() async {
  try {
    final String response = await rootBundle.loadString('assets/data/products.json');
    final List<dynamic> data = json.decode(response);
    return data.map((item) => Product.fromJson(item)).toList();
  } catch (e) {
    print("Veri yükleme hatası: $e");
    return [];
  }
}
