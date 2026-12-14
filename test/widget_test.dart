import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog/data/cart.dart';
import 'package:mini_katalog/main.dart';

void main() {
  testWidgets('Ana sayfa ürünleri listeler, detay ve sepet akışı çalışır', (tester) async {
    // Telefon ekran boyutu (390x844)
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    Cart.instance.clear();
    await tester.pumpWidget(const MiniKatalogApp());

    // JSON verisi yüklenene kadar bekle
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();

    expect(find.text('Keşfet'), findsOneWidget);
    expect(find.text('Lale Desenli Ebru Tablo'), findsOneWidget);

    // Ürün kartına dokun -> detay sayfası (Route Arguments)
    await tester.ensureVisible(find.text('Lale Desenli Ebru Tablo'));
    await tester.tap(find.text('Lale Desenli Ebru Tablo'));
    await tester.pumpAndSettle();
    expect(find.text('Ürün Detayı'), findsOneWidget);

    // Sepete ekle -> sepet sayısı 1
    await tester.tap(find.text('Sepete Ekle'));
    await tester.pump();
    expect(Cart.instance.count, 1);

    // Sepet sayfasına git
    await tester.tap(find.byIcon(Icons.shopping_bag_outlined));
    await tester.pumpAndSettle();
    expect(find.text('Sepetim'), findsOneWidget);
    expect(find.text('Siparişi Tamamla'), findsOneWidget);
  });
}
