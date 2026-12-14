# Zanaat Çarşısı — Mini Katalog Uygulaması

Flutter ile geliştirilmiş, **geleneksel el sanatları ve dijital tasarım ürünlerini** listeleyen bir mini katalog uygulaması. Ebru, çini, kilim, bakır ve hat gibi geleneksel ürünlerin yanında dijital tezhip, piksel sanat ve 3D kalıplı seramik gibi karma/dijital ürünler de katalogda yer alır.

> Mobil Uygulama Geliştirme (Android - iOS) eğitimi proje çıktısı.

## Proje Bilgileri

| | |
|---|---|
| **Proje adı** | Zanaat Çarşısı (mini_katalog) |
| **Flutter sürümü** | Flutter 3.50.3 (stable), Dart 3.14.3 ile derlenip test edildi · en az Flutter 3.24 / Dart 3.5 gerekir |
| **Paketler** | Yalnızca Flutter SDK (`material.dart`) — ekstra paket kullanılmamıştır |
| **Platform** | Android (emülatör / fiziksel cihaz), iOS, Web |

## Özellikler

- **Ana sayfa:** arama kutusu, kampanya banner'ı, kategori filtresi (Tümü / Geleneksel / Dijital / Karma), `GridView` ile ürün kartları
- **Ürün detayı:** büyük görsel (Hero animasyonu), açıklama, fiyat, özellik kutuları, "Sepete Ekle" butonu
- **Sepet (simülasyon):** adet artır/azalt, ürün çıkarma, toplam tutar, sipariş tamamlama diyaloğu, boş sepet ekranı
- **Navigasyon:** Named Routes (`/`, `/detail`, `/cart`) ve Route Arguments ile ürün nesnesini detay sayfasına taşıma
- **Veri:** `assets/data/products.json` dosyasından okunan JSON (API simülasyonu), `Product.fromJson / toJson` model sınıfı
- **State:** `setState` (arama/filtre) ve `ChangeNotifier` + `ListenableBuilder` (sepet rozeti ve sepet ekranı)
- **Asset yönetimi:** ürün görselleri ve banner `Image.asset` ile

## Ekran Görüntüleri

Uygulamanın Web ve Android sürümlerinden alınan ekran görüntüleri aşağıda yer almaktadır.

### Web Sürümü

| Ana sayfa | Ürün detayı | Sepet | Sipariş onayı | Boş sepet |
|---|---|---|---|---|
| ![](docs/screenshots/01-ana-sayfa.jpg) | ![](docs/screenshots/02-urun-detay.jpg) | ![](docs/screenshots/03-sepet.jpg) | ![](docs/screenshots/04-siparis-onay.jpg) | ![](docs/screenshots/05-bos-sepet.jpg) |

### Android Sürümü

| Ana sayfa | Ürün detayı | Sepet |
|---|---|---|
| ![](docs/screenshots/01-home-android.png) | ![](docs/screenshots/02-product-detail-android.png) | ![](docs/screenshots/03-cart-android.png) |

| Boş sepet | Sipariş onayı |
|---|---|
| ![](docs/screenshots/04-empty-cart-android.png) | ![](docs/screenshots/05-order-success-android.png) |

> Android ekran görüntüleri Android 17 (API 37) Pixel 7 emülatöründen alınmıştır.
## Çalıştırma Adımları

1. Flutter SDK'nın kurulu olduğunu doğrulayın:
   ```bash
   flutter doctor
   ```
2. Projeyi indirin:
   ```bash
 git clone https://github.com/galibeyilmaz/zanaat-carsisi-flutter.git
   cd 4-flutter-mini-katalog
   ```
3. Platform klasörlerini oluşturun (yalnızca ilk seferde; mevcut `lib/`, `assets/` ve `pubspec.yaml` dosyalarına dokunmaz):
   ```bash
   flutter create . --project-name mini_katalog --platforms=android,ios,web
   ```
4. Bağımlılıkları yükleyin:
   ```bash
   flutter pub get
   ```
5. Android emülatörünü (Android Studio → Device Manager) veya fiziksel cihazı açın ve çalıştırın:
   ```bash
   flutter run
   ```
   Tarayıcıda denemek için: `flutter run -d chrome`
6. Testler: `flutter test` (model, sepet ve ana sayfa → detay → sepet akışını kapsayan 4 test)

> Not: Flutter 3.47 ve sonrasında `flutter analyze`, `material.dart` için "deprecated" bilgi notu gösterir. Bu yalnızca bir bilgilendirmedir; eğitim kapsamı gereği varsayılan `material.dart` kullanılmıştır ve uygulama sorunsuz çalışır.

## Klasör Yapısı

```
lib/
├── main.dart                 # Uygulama girişi, MaterialApp
├── app_routes.dart           # Named Routes tanımları
├── models/product.dart       # Product modeli (fromJson / toJson), fiyat biçimlendirme
├── data/
│   ├── product_repository.dart  # JSON'dan ürün okuma (API simülasyonu)
│   └── cart.dart                # Sepet (ChangeNotifier)
├── screens/
│   ├── home_screen.dart         # Ana sayfa: arama, banner, kategori, GridView
│   ├── product_detail_screen.dart
│   └── cart_screen.dart
├── widgets/
│   ├── product_card.dart
│   └── cart_button.dart         # Rozetli sepet ikonu
└── theme/app_theme.dart      # Renkler ve tema
assets/
├── data/products.json        # 8 ürünlük JSON veri
└── images/                   # Ürün görselleri ve banner
test/product_test.dart        # Model ve sepet birim testleri
```

## Veri Kaynağı

Ürün verileri eğitim amaçlı olarak hazırlanmış yerel bir JSON dosyasından (`assets/data/products.json`) okunur; yapısı `https://wantapi.com/products.php` örnek API'sinin yanıt biçimine benzer (`status`, `count`, `data[]`). Görseller proje için özel olarak hazırlanmıştır.
