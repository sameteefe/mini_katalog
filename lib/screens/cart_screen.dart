import 'package:flutter/material.dart';

import '../data/cart.dart';
import '../utils/format.dart';
import '../widgets/product_image.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  void _checkout() {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sipariş alındı'),
        content: const Text(
          'Bu bir demo uygulamadır; gerçek bir ödeme yapılmadı.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tamam'),
          ),
        ],
      ),
    );
    setState(() => Cart.clear());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sepet')),
      body: Cart.items.isEmpty ? _buildEmpty() : _buildList(),
      bottomNavigationBar: Cart.items.isEmpty ? null : _buildFooter(),
    );
  }

  Widget _buildEmpty() {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 56,
            color: Color(0xFFC7C7CC),
          ),
          SizedBox(height: 12),
          Text(
            'Sepetin boş',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 4),
          Text(
            'Alışverişe başlamak için ürün ekle.',
            style: TextStyle(fontSize: 13, color: Color(0xFF8E8E93)),
          ),
        ],
      ),
    );
  }

  Widget _buildList() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: Cart.items.length,
      itemBuilder: (context, index) {
        final item = Cart.items[index];
        final product = item.product;
        return ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Container(
              width: 56,
              height: 56,
              color: const Color(0xFFF5F5F7),
              child: ProductImage(asset: product.imageAsset, fit: BoxFit.cover),
            ),
          ),
          title: Text(
            product.name,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          subtitle: Text(
            item.quantity > 1
                ? '${item.quantity} x ${product.price}'
                : product.price,
          ),
          trailing: IconButton(
            tooltip: 'Sepetten çıkar',
            icon: const Icon(Icons.remove_circle_outline),
            onPressed: () => setState(() => Cart.removeOne(product)),
          ),
        );
      },
    );
  }

  Widget _buildFooter() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Text(
                  'Toplam (${Cart.count} ürün)',
                  style: const TextStyle(color: Color(0xFF8E8E93)),
                ),
                const Spacer(),
                Text(
                  formatPrice(Cart.total),
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _checkout,
                child: const Text('Ödemeye Geç'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
