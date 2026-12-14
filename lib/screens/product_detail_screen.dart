import 'package:flutter/material.dart';

import '../data/cart.dart';
import '../models/product.dart';
import '../theme/app_theme.dart';
import '../widgets/cart_button.dart';

/// Ürün detay sayfası. Ürün, Navigator ile argüman olarak gelir.
class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Route Arguments ile gönderilen ürünü al
    final product = ModalRoute.of(context)!.settings.arguments as Product;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ürün Detayı'),
        actions: const [CartButton(), SizedBox(width: 8)],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          Hero(
            tag: 'product-${product.id}',
            child: AspectRatio(
              aspectRatio: 1.15,
              child: Image.asset(product.image, fit: BoxFit.cover),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Chip(
                  label: Text(product.category),
                  backgroundColor: AppColors.sand,
                  side: BorderSide.none,
                  visualDensity: VisualDensity.compact,
                ),
                const SizedBox(height: 8),
                Text(product.name,
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                Text(product.tagline,
                    style: const TextStyle(
                        color: AppColors.textMuted, fontStyle: FontStyle.italic)),
                const SizedBox(height: 12),
                Text(product.formattedPrice,
                    style: const TextStyle(
                        fontSize: 26, fontWeight: FontWeight.w800, color: AppColors.terra)),
                const SizedBox(height: 20),
                const Text('Açıklama',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                Text(product.description, style: const TextStyle(height: 1.5)),
                const SizedBox(height: 20),
                const Text('Özellikler',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                const SizedBox(height: 10),
                Row(
                  children: product.specs.entries
                      .map((e) => Expanded(child: _SpecBox(title: e.key, value: e.value)))
                      .toList(),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: ListenableBuilder(
            listenable: Cart.instance,
            builder: (context, _) {
              final inCart = Cart.instance.contains(product);
              return FilledButton.icon(
                onPressed: () {
                  Cart.instance.add(product);
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(SnackBar(
                      content: Text('${product.name} sepete eklendi'),
                      duration: const Duration(seconds: 1),
                    ));
                },
                icon: Icon(inCart ? Icons.check : Icons.add_shopping_cart),
                label: Text(inCart ? 'Sepette · Bir tane daha ekle' : 'Sepete Ekle'),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _SpecBox extends StatelessWidget {
  final String title;
  final String value;

  const _SpecBox({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.sand),
      ),
      child: Column(
        children: [
          Text(title.toUpperCase(),
              style: const TextStyle(fontSize: 10, color: AppColors.textMuted, letterSpacing: 0.5)),
          const SizedBox(height: 4),
          Text(value,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
        ],
      ),
    );
  }
}
