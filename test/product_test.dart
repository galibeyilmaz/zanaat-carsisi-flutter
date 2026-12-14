import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog/data/cart.dart';
import 'package:mini_katalog/models/product.dart';

void main() {
  const json = {
    'id': 1,
    'name': 'Lale Desenli Ebru Tablo',
    'tagline': 'Su üstünde doğan çiçekler.',
    'description': 'Açıklama',
    'price': 1250,
    'category': 'Geleneksel',
    'image': 'assets/images/ebru-tablo.png',
    'specs': {'Boyut': '35x50 cm'},
  };

  test('Product.fromJson ve toJson', () {
    final product = Product.fromJson(json);
    expect(product.name, 'Lale Desenli Ebru Tablo');
    expect(product.price, 1250.0);
    expect(product.specs['Boyut'], '35x50 cm');
    expect(product.toJson()['id'], 1);
  });

  test('Fiyat Türkçe biçimde gösterilir', () {
    expect(formatPrice(1250), '1.250,00 ₺');
    expect(formatPrice(95), '95,00 ₺');
  });

  test('Sepete ekleme, azaltma ve toplam', () {
    final cart = Cart.instance..clear();
    final product = Product.fromJson(json);
    cart.add(product);
    cart.add(product);
    expect(cart.count, 2);
    expect(cart.totalPrice, 2500.0);
    cart.decrease(product);
    expect(cart.count, 1);
    cart.remove(product);
    expect(cart.isEmpty, true);
  });
}
