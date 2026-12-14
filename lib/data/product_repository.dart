import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/product.dart';

/// Ürünleri assets/data/products.json dosyasından okur (API simülasyonu).
class ProductRepository {
  static const _path = 'assets/data/products.json';

  Future<List<Product>> fetchProducts() async {
    // Gerçek bir API isteğini taklit etmek için kısa bir gecikme
    await Future<void>.delayed(const Duration(milliseconds: 400));

    final raw = await rootBundle.loadString(_path);
    final json = jsonDecode(raw) as Map<String, dynamic>;
    final list = json['data'] as List<dynamic>;

    return list
        .map((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
