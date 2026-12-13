import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/product.dart';

class ProductRepository {
  static Future<List<Product>> loadProducts() async {
    final text = await rootBundle.loadString('assets/data/products.json');
    final json = jsonDecode(text) as Map<String, dynamic>;
    final data = json['data'] as List<dynamic>;
    return data
        .map((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
