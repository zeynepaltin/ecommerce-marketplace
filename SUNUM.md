# Moon Light · Ekip katkıları

CSE 301 · Çok satıcılı e-ticaret pazaryeri

Asıl geliştirme deposuna erişim kayboldu. Bu dalda 17 Aralık 2026'da hazırlanan altı dokümantasyon commit'i, teslim raporunun 2. tablosundaki görevleri yedek depodaki kod ve testlerle eşleştirir. Bölümler uygulama akışını izler. Her başlıktaki isim, raporda o görevden sorumlu kişiyi gösterir. Bireysel geliştirme tarihleri bilinmiyor.

### Yedekteki kayıtlar

| Tarih | GitHub hesabı | Kaydedilen içerik |
| --- | --- | --- |
| 17 Ekim 2026 | zeynepaltin | [İlk proje yapısı ve veritabanı şeması](https://github.com/zeynepaltin/ecommerce-marketplace/commit/f4e4e608609eeee79b7ae10dbeafa3b3bd55e06f) |
| 13 Kasım 2026 | mehmetcolaker | [Uygulama, SQL dosyaları, testler ve raporlar](https://github.com/zeynepaltin/ecommerce-marketplace/commit/539b01a5d97fc4b70bb52159d3384f5111232b16) |

Aşağıdaki bağlantılar 13 Kasım sürümüne gider. Test bağlantıları ilgili senaryoları gösterir. Bu dokümantasyon çalışmasında testler yeniden çalıştırılmadı.

## Mehmet Çolaker · Veri modeli ve performans ölçümü

Bir sipariş birden çok ürün satırı içerebilir. [Orders ve OrderItem tablosu](https://github.com/zeynepaltin/ecommerce-marketplace/blob/539b01a5d97fc4b70bb52159d3384f5111232b16/2.%C3%B6dev/MoonLight_CSE301_Part2_Code/database/MoonLight_CSE301_Part1_DB.sql#L125-L147) bu ilişkiyi `OrderID` üzerinden kurar. Her satırda ürün adedinin pozitif olması gerekir.

[Database.call](https://github.com/zeynepaltin/ecommerce-marketplace/blob/539b01a5d97fc4b70bb52159d3384f5111232b16/2.%C3%B6dev/MoonLight_CSE301_Part2_Code/backend/app/database.py#L41-L63) prosedür parametrelerini sorgudan ayrı iletir. [E2 ölçümünde](https://github.com/zeynepaltin/ecommerce-marketplace/blob/539b01a5d97fc4b70bb52159d3384f5111232b16/2.%C3%B6dev/MoonLight_CSE301_Part2_Code/tools/efficiency_results.json#L28-L50) aynı müşterinin sipariş geçmişi için ayrı sorgular 24 gidiş-dönüş gerektirirken birleştirilmiş sorgu tek gidiş-dönüşle tamamlanır. Bu sonuç deneyde kullanılan örnek veriye aittir.

## Emre Sefa Kazan · Giriş, oturum ve ürün kataloğu

[Giriş ve çıkış kodu](https://github.com/zeynepaltin/ecommerce-marketplace/blob/539b01a5d97fc4b70bb52159d3384f5111232b16/2.%C3%B6dev/MoonLight_CSE301_Part2_Code/backend/app/routers/auth.py#L31-L51) e-posta adresini standartlaştırır, parola doğrulamasını yapar ve hesap etkinse oturumu başlatır. [Katalog katmanı](https://github.com/zeynepaltin/ecommerce-marketplace/blob/539b01a5d97fc4b70bb52159d3384f5111232b16/2.%C3%B6dev/MoonLight_CSE301_Part2_Code/backend/app/repositories.py#L25-L31) arama, kategori ve sıralama tercihlerini prosedüre iletir.

[Web testi](https://github.com/zeynepaltin/ecommerce-marketplace/blob/539b01a5d97fc4b70bb52159d3384f5111232b16/2.%C3%B6dev/MoonLight_CSE301_Part2_Code/tests/test_web.py#L44-L52) yanlış parola ve kayıtlı olmayan e-posta için aynı hata mesajını bekler. Oturum açmadan sepete giden ziyaretçi giriş ekranına yönlendirilir.

## Ahmet Yasin Akyüz · Sepet, ödeme ve sipariş geçmişi

[Müşteri işlemleri](https://github.com/zeynepaltin/ecommerce-marketplace/blob/539b01a5d97fc4b70bb52159d3384f5111232b16/2.%C3%B6dev/MoonLight_CSE301_Part2_Code/backend/app/repositories.py#L34-L43) sepeti günceller ve ödeme sırasında [sp_place_order](https://github.com/zeynepaltin/ecommerce-marketplace/blob/539b01a5d97fc4b70bb52159d3384f5111232b16/2.%C3%B6dev/MoonLight_CSE301_Part2_Code/database/MoonLight_CSE301_Part2_Procedures_Triggers.sql#L269-L297) prosedürünü çağırır. Sipariş geçmişinde [sp_get_customer_orders](https://github.com/zeynepaltin/ecommerce-marketplace/blob/539b01a5d97fc4b70bb52159d3384f5111232b16/2.%C3%B6dev/MoonLight_CSE301_Part2_Code/database/MoonLight_CSE301_Part2_Procedures_Triggers.sql#L300-L311) dört tabloyu birleştirir. Müşteri filtresi sonuçları ilgili hesapla sınırlar. `GROUP BY` her siparişi tek satırda toplar.

[Veritabanı testi](https://github.com/zeynepaltin/ecommerce-marketplace/blob/539b01a5d97fc4b70bb52159d3384f5111232b16/2.%C3%B6dev/MoonLight_CSE301_Part2_Code/tests/test_database.py#L134-L150) iki üründen toplam beş adet içeren siparişin geçmişte tek satır olarak görünmesini ve stokların alınan miktar kadar azalmasını kontrol eder.

## Hüseyin Gürses · Satıcı stokları ve sevkiyat

[Satıcı işlemleri](https://github.com/zeynepaltin/ecommerce-marketplace/blob/539b01a5d97fc4b70bb52159d3384f5111232b16/2.%C3%B6dev/MoonLight_CSE301_Part2_Code/backend/app/repositories.py#L56-L68) stok güncelleme, gönderi oluşturma ve takip adımlarını kapsar. [Bekleyen ürün sorgusu](https://github.com/zeynepaltin/ecommerce-marketplace/blob/539b01a5d97fc4b70bb52159d3384f5111232b16/2.%C3%B6dev/MoonLight_CSE301_Part2_Code/database/MoonLight_CSE301_Part2_Procedures_Triggers.sql#L531-L542) satıcıya göre filtreler. `LEFT JOIN` sonrasında `si.ShipmentItemID IS NULL` koşulu yalnızca henüz gönderiye eklenmemiş satırları seçer.

[Sevkiyat testi](https://github.com/zeynepaltin/ecommerce-marketplace/blob/539b01a5d97fc4b70bb52159d3384f5111232b16/2.%C3%B6dev/MoonLight_CSE301_Part2_Code/tests/test_database.py#L167-L193) aynı ürün satırlarının ikinci kez gönderilmesini engelleyen kuralı ve tüm gönderiler teslim edildiğinde siparişin `DELIVERED` durumuna geçmesini kontrol eder.

## Zeynep Sümeyra Altın · Veri bütünlüğü ve ürün yorumları

[Yorum işlemi](https://github.com/zeynepaltin/ecommerce-marketplace/blob/539b01a5d97fc4b70bb52159d3384f5111232b16/2.%C3%B6dev/MoonLight_CSE301_Part2_Code/backend/app/repositories.py#L44-L45) müşteri, ürün, puan ve yorum metnini `sp_add_review` prosedürüne gönderir. [Yorum tetikleyicisi](https://github.com/zeynepaltin/ecommerce-marketplace/blob/539b01a5d97fc4b70bb52159d3384f5111232b16/2.%C3%B6dev/MoonLight_CSE301_Part2_Code/database/MoonLight_CSE301_Part2_Procedures_Triggers.sql#L922-L928) ilgili müşterinin ürünü içeren teslim edilmiş bir siparişi olup olmadığını satır eklenmeden önce kontrol eder.

[Veritabanı testi](https://github.com/zeynepaltin/ecommerce-marketplace/blob/539b01a5d97fc4b70bb52159d3384f5111232b16/2.%C3%B6dev/MoonLight_CSE301_Part2_Code/tests/test_database.py#L195-L202) teslim alınan ürüne yorum ekler. Ardından teslim alınmayan ürüne yorum yazma girişiminin ve 6 puanlık değerlendirmenin reddedilmesini ayrı ayrı sınar.

## Ulaş Budak · Yönetici paneli ve uçtan uca web testleri

[Yönetici paneli](https://github.com/zeynepaltin/ecommerce-marketplace/blob/539b01a5d97fc4b70bb52159d3384f5111232b16/2.%C3%B6dev/MoonLight_CSE301_Part2_Code/backend/app/routers/admin.py#L37-L40) platform özetini, sipariş durumlarını, en iyi satıcıları ve çevrimiçi kullanıcıları gösterir. [AdminRepository.top_sellers](https://github.com/zeynepaltin/ecommerce-marketplace/blob/539b01a5d97fc4b70bb52159d3384f5111232b16/2.%C3%B6dev/MoonLight_CSE301_Part2_Code/backend/app/repositories.py#L71-L75) listedeki satıcı sayısını SQL prosedürüne iletir.

[Yetki testi](https://github.com/zeynepaltin/ecommerce-marketplace/blob/539b01a5d97fc4b70bb52159d3384f5111232b16/2.%C3%B6dev/MoonLight_CSE301_Part2_Code/tests/test_web.py#L59-L61) müşterinin yönetici paneline erişemediğini kontrol eder. [Mağaza onayı testi](https://github.com/zeynepaltin/ecommerce-marketplace/blob/539b01a5d97fc4b70bb52159d3384f5111232b16/2.%C3%B6dev/MoonLight_CSE301_Part2_Code/tests/test_web.py#L137-L153) yeni satıcının başvurusundan yöneticinin hesabı etkinleştirmesine kadar olan adımları izler.

**Canlı gösterim** için yerel kopyada `top_sellers(5)` çağrısını `top_sellers(3)` olarak değiştirip paneli yenileyin. Listede en fazla üç satıcı görünür.
