# Mini Katalog Uygulaması

Mobil uygulama geliştirme haftasının Flutter projesi olarak geliştirdiğim mini katalog uygulaması. Eğitim PDF'inde verilen örnek ekran görüntülerinden esinlenerek ürün listesi, ürün detayı ve sepet ekranlarını tasarladım. Üzerine arama, banner altında dinamik ürün sayısı, Checkout onay diyaloğu ve `wantapi.com` üzerinden gelen banner görseli gibi küçük eklemeler yaptım.

## Ekran Görüntüleri

### Ana Sayfa (Discover)
Banner, arama çubuğu, "Total of 20 products" sayacı ve 2 sütunlu GridView ile ürün kartları.

![home](screenshots/home.png)

### Arama
Ad veya tagline üzerinden filtreleme. Banner altındaki sayaç anlık güncellenir ("N of 20 products").

![search](screenshots/search.png)

### Ürün Detayı
Büyük görsel, ad, tagline, açıklama, teknik özellikler ve Add to Cart butonu.

![detail](screenshots/detail.png)

### Sepet (Dolu)
Sepete eklenen ürünler, satır bazında çıkarma butonu, toplam fiyatı gösteren Checkout butonu.

![cart](screenshots/cart.png)

### Checkout Onay Diyaloğu
Cancel / Confirm seçenekli onay penceresi. Confirm sepeti temizler.

![checkout](screenshots/checkout.png)

### Sepet (Boş)
İllüstratif boş durum, Checkout butonu devre dışı.

![cart_empty](screenshots/cart_empty.png)

## Özellikler

- Discover ana sayfası: Banner görseli, ürün arama, dinamik ürün sayısı, 2 sütunlu GridView
- Ürün detay sayfası: Görsel, ad, tagline, açıklama, teknik özellikler, Add to Cart
- Sepet sayfası: Boş ve dolu state, ürün çıkarma, toplam fiyat, Checkout dialog
- JSON simülasyonu: 20 ürün içeren `assets/products.json` (envelope yapısı: `status`, `meta`, `data`)
- Sayfa geçişleri: Named Routes (`/`, `/detail`, `/cart`) ve `Navigator.pushNamed` ile Route Arguments
- Basit state yönetimi: `ChangeNotifier` ve `AnimatedBuilder` (harici paket yok)
- Sadece `flutter/material.dart`, `flutter/foundation.dart`, `flutter/services.dart` ve `dart:convert` kullanıldı

## Kullanılan Flutter Sürümü

- Flutter 3.41.9 (stable kanalı)
- Dart 3.11.5
- Target Android SDK 36

## Çalıştırma Adımları

1. Flutter SDK kurulu olmalıdır (`flutter --version` ile doğrulayın).
2. Projeyi klonlayın:
   ```
   git clone <repo-url>
   cd mini_katalog
   ```
3. Bağımlılıkları yükleyin:
   ```
   flutter pub get
   ```
4. Bir Android emulator veya fiziksel cihaz bağlı olduğundan emin olun:
   ```
   flutter devices
   ```
5. Uygulamayı çalıştırın:
   ```
   flutter run
   ```

## Klasör Yapısı

```
mini_katalog/
  assets/
    products.json
  lib/
    main.dart
    models/
      product.dart
    services/
      cart_service.dart
    screens/
      home_screen.dart
      product_detail_screen.dart
      cart_screen.dart
  screenshots/
  pubspec.yaml
  README.md
```

## Veri Kaynağı

- `assets/products.json` - 20 ürünlük yerel JSON dosyası
- Banner görseli: `https://wantapi.com/assets/banner.png`
- Ürün görselleri: `https://wantapi.com/assets/images/*.png`
