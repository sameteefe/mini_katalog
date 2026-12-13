import 'package:flutter/material.dart';

import '../data/cart.dart';
import '../data/product_repository.dart';
import '../models/product.dart';
import '../widgets/cart_button.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final Future<List<Product>> _productsFuture;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _productsFuture = ProductRepository.loadProducts();
  }

  List<Product> _filter(List<Product> products) {
    final query = _query.trim().toLowerCase();
    if (query.isEmpty) return products;
    return products
        .where(
          (p) =>
              p.name.toLowerCase().contains(query) ||
              p.tagline.toLowerCase().contains(query),
        )
        .toList();
  }

  Future<void> _openDetail(Product product) async {
    await Navigator.pushNamed(context, '/detail', arguments: product);
    if (mounted) setState(() {});
  }

  Future<void> _openCart() async {
    await Navigator.pushNamed(context, '/cart');
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: FutureBuilder<List<Product>>(
          future: _productsFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return const Center(child: Text('Ürünler yüklenemedi.'));
            }
            final products = _filter(snapshot.data!);
            return ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              children: [
                _buildHeader(),
                const SizedBox(height: 16),
                _buildSearch(),
                const SizedBox(height: 16),
                if (_query.isEmpty) ...[
                  _buildBanner(),
                  const SizedBox(height: 20),
                ],
                if (products.isEmpty)
                  const Padding(
                    padding: EdgeInsets.only(top: 48),
                    child: Center(
                      child: Text(
                        'Aramana uygun ürün bulunamadı.',
                        style: TextStyle(color: Color(0xFF8E8E93)),
                      ),
                    ),
                  )
                else
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: products.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 20,
                          crossAxisSpacing: 12,
                          childAspectRatio: 0.68,
                        ),
                    itemBuilder: (context, index) {
                      final product = products[index];
                      return ProductCard(
                        product: product,
                        onTap: () => _openDetail(product),
                      );
                    },
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Keşfet',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 2),
              Text(
                'Sana uygun cihazı bul.',
                style: TextStyle(fontSize: 14, color: Color(0xFF8E8E93)),
              ),
            ],
          ),
        ),
        CartButton(count: Cart.count, onPressed: _openCart),
      ],
    );
  }

  Widget _buildSearch() {
    return TextField(
      onChanged: (value) => setState(() => _query = value),
      decoration: InputDecoration(
        hintText: 'Ürün ara',
        prefixIcon: const Icon(Icons.search, color: Color(0xFF8E8E93)),
        filled: true,
        fillColor: const Color(0xFFF2F2F7),
        isDense: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildBanner() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: AspectRatio(
        aspectRatio: 2118 / 474,
        child: Image.asset(
          'assets/images/banner.png',
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Container(
            color: const Color(0xFFF2F2F7),
            alignment: Alignment.center,
            child: const Text(
              'Mini Katalog',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ),
    );
  }
}
