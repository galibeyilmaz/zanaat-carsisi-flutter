import 'package:flutter/material.dart';

import 'screens/cart_screen.dart';
import 'screens/home_screen.dart';
import 'screens/product_detail_screen.dart';

/// Uygulamadaki tüm sayfa adresleri (Named Routes) tek yerde tanımlanır.
class AppRoutes {
  static const home = '/';
  static const detail = '/detail'; // argüman olarak Product alır
  static const cart = '/cart';

  static Map<String, WidgetBuilder> get routes => {
        home: (_) => const HomeScreen(),
        detail: (_) => const ProductDetailScreen(),
        cart: (_) => const CartScreen(),
      };
}
