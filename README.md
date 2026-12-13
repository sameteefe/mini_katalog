# Mini Katalog

Flutter ile geliştirilmiş basit bir ürün kataloğu uygulaması. Ürünler uygulamanın içindeki bir JSON dosyasından okunur ve iki sütunlu kartlar halinde listelenir. Ürün adına göre arama yapılabilir, ürün detayı görüntülenebilir ve ürünler sepete eklenip çıkarılabilir.

## Kullanılan teknolojiler

- **Flutter:** 3.50.3 (stable)
- **Dart:** 3.14.3
- Sadece `material.dart`, ek paket kullanılmadı.

## Özellikler

- Ana sayfa: arama kutusu, banner ve `GridView` ile ürün kartları
- Ürün detayı: görsel, açıklama, özellikler ve "Sepete Ekle" butonu
- Sepet: `ListView.builder` ile ürün listesi, ürün çıkarma, toplam tutar ve ödeme simülasyonu
- Sayfa geçişleri named routes ile yapılır, ürün bilgisi detay sayfasına route argument olarak taşınır.
- Ürün verisi `assets/data/products.json` dosyasından `fromJson` ile model sınıfına dönüştürülür.

## Klasör yapısı

- `lib/main.dart`: uygulama, tema ve route tanımları
- `lib/models/`: `Product` ve `CartItem` sınıfları
- `lib/data/`: JSON dosyasını okuma ve sepet
- `lib/screens/`: ana sayfa, ürün detayı ve sepet ekranları
- `lib/widgets/`: ürün kartı, sepet butonu ve ürün görseli
- `lib/utils/`: fiyat biçimlendirme
- `assets/data/products.json`: ürün verileri
- `assets/images/`: banner ve ürün görselleri

## Çalıştırma

Gereksinimler: Flutter SDK, Android Studio ve bir Android emülatörü (veya fiziksel Android cihaz).

1. Projeyi indirin:

```bash
git clone https://github.com/sameteefe/mini_katalog.git
cd mini_katalog
```

2. Paketleri yükleyin:

```bash
flutter pub get
```

3. Android emülatörünü açın ve uygulamayı çalıştırın:

```bash
flutter run
```

## Ekran görüntüleri

| Ana sayfa | Arama | Ürün detayı | Sepet | Boş sepet |
|---|---|---|---|---|
| ![Ana sayfa](screenshots/1-ana-sayfa.png) | ![Arama](screenshots/2-arama.png) | ![Ürün detayı](screenshots/3-urun-detayi.png) | ![Sepet](screenshots/4-sepet.png) | ![Boş sepet](screenshots/5-bos-sepet.png) |

Ekran görüntüleri uygulamanın telefon ekranı boyutunda (390x844) çalıştırılan web derlemesinden alınmıştır.

## Veri kaynağı

Ürün verileri ve görseller eğitim amaçlı [wantapi.com](https://wantapi.com/products.php) adresinden alınmıştır. Ürün adları ve markalar sahiplerine aittir.
