# Mini Katalog Uygulaması

Bu proje, Flutter Günlük Eğitim programı kapsamında geliştirilmiş temel bir mobil katalog uygulamasıdır. Uygulama, modern bir e-ticaret arayüzü sunarken temel Flutter konseptlerini (Widget'lar, Navigasyon, JSON Veri Yönetimi) öğretmeyi hedefler.

## 🚀 Özellikler
- **Dinamik Ürün Listeleme:** `GridView.builder` kullanılarak şık kart tasarımları ile ürünlerin sergilenmesi.
- **Detay Sayfası:** Her ürün için özel açıklama, fiyat ve teknik özelliklerin (`specs`) gösterildiği detay ekranı.
- **Sepet Sistemi Simülasyonu:** Ürünleri sepete ekleme, çıkarma ve toplam tutarın anlık hesaplanması.
- **Gelişmiş Navigasyon:** İsimlendirilmiş rotalar (`Named Routes`) ve sayfalar arası veri taşıma (`Route Arguments`).
- **Veri Yönetimi:** Ürün verilerinin yerel bir JSON dosyasından (`assets/data/products.json`) asenkron olarak okunması.
- **Arama Fonksiyonu:** Ürün isimlerine göre anlık filtreleme.

## 🛠️ Kullanılan Teknolojiler
- **Flutter SDK:** 3.11.1+
- **Dart:** Tip güvenli ve modern programlama dili.
- **Asset Yönetimi:** Yerel görsel (`Image.asset`) ve JSON dosyası kullanımı.

## 📁 Proje Yapısı
```text
lib/
├── models/
│   └── product.dart      # Veri modeli ve JSON dönüştürme mantığı
├── pages/
│   ├── home_page.dart    # Ana sayfa ve ürün listeleme
│   ├── detail_page.dart  # Ürün detay ekranı
│   └── cart_page.dart    # Sepet ve ödeme ekranı
└── main.dart             # Uygulama giriş noktası ve rota tanımları
```

## ⚙️ Kurulum ve Çalıştırma
1. Proje dizinine gidin:
   ```bash
   cd mini_katalog
   ```
2. Bağımlılıkları yükleyin:
   ```bash
   flutter pub get
   ```
3. Uygulamayı çalıştırın:
   ```bash
   flutter run
   ```

**Not:** Bu proje eğitim amaçlı geliştirilmiştir. Herhangi bir harici paket (`provider`, `http` vb.) kullanılmadan, tamamen Flutter'ın temel yapı taşları ile inşa edilmiştir.
