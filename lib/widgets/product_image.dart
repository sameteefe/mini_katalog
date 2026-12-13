import 'package:flutter/material.dart';

class ProductImage extends StatelessWidget {
  final String asset;
  final BoxFit fit;

  const ProductImage({
    super.key,
    required this.asset,
    this.fit = BoxFit.contain,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      asset,
      fit: fit,
      errorBuilder: (context, error, stackTrace) => const Center(
        child: Icon(Icons.image_outlined, size: 36, color: Color(0xFFBDBDBD)),
      ),
    );
  }
}
