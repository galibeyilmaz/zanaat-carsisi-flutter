/// Ürün model sınıfı: JSON verisini Dart nesnesine (ve tersine) çevirir.
class Product {
  final int id;
  final String name;
  final String tagline;
  final String description;
  final double price;
  final String category;
  final String image;
  final Map<String, String> specs;

  const Product({
    required this.id,
    required this.name,
    required this.tagline,
    required this.description,
    required this.price,
    required this.category,
    required this.image,
    this.specs = const {},
  });

  /// JSON (Map) -> Product
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      name: json['name'] as String,
      tagline: json['tagline'] as String? ?? '',
      description: json['description'] as String? ?? '',
      price: (json['price'] as num).toDouble(),
      category: json['category'] as String? ?? 'Diğer',
      image: json['image'] as String,
      specs: (json['specs'] as Map<String, dynamic>? ?? {})
          .map((key, value) => MapEntry(key, value.toString())),
    );
  }

  /// Product -> JSON (Map)
  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'tagline': tagline,
        'description': description,
        'price': price,
        'category': category,
        'image': image,
        'specs': specs,
      };

  /// Fiyatı "1.250,00 ₺" biçiminde gösterir.
  String get formattedPrice => formatPrice(price);
}

/// Türkçe para biçimi (ekstra paket kullanmadan).
String formatPrice(double value) {
  final parts = value.toStringAsFixed(2).split('.');
  final whole = parts[0];
  final buffer = StringBuffer();
  for (var i = 0; i < whole.length; i++) {
    if (i > 0 && (whole.length - i) % 3 == 0) buffer.write('.');
    buffer.write(whole[i]);
  }
  return '$buffer,${parts[1]} ₺';
}
