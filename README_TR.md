# Arduvaz

[English](README.md) · **Türkçe**

MyBB 1.8 için sade, modern ve mobil uyumlu bir tema. Arduvaz taşının gri-mavi tonlarından adını alır: açık zemin, koyu arduvaz vurgular, Inter yazı tipi ve kart tabanlı bir düzen.

Ön yüzün tamamını kapsar: ana sayfa, forum ve konu sayfaları, profil, üye listesi, kullanıcı ve moderatör panelleri, özel mesajlar, arama ve diğerleri.

Yönetim paneli için aynı görünümdeki Admin CP stili ayrı bir depoda: [mybbtr/arduvaz-admin](https://github.com/mybbtr/arduvaz-admin).

![Ana sayfa](screenshots/index.png)

## Ekran görüntüleri

### Forum

| Forum | Konu |
|---|---|
| ![Forum görünümü](screenshots/forumdisplay.png) | ![Konu görünümü](screenshots/showthread.png) |

| Profil | Üye listesi |
|---|---|
| ![Profil](screenshots/profile.png) | ![Üye listesi](screenshots/memberlist.png) |

| Kullanıcı paneli |
|---|
| ![Kullanıcı paneli](screenshots/usercp.png) |

### Mobil

| Ana sayfa | Konu |
|---|---|
| <img src="screenshots/mobile-index.png" alt="Mobil ana sayfa" width="320"> | <img src="screenshots/mobile-showthread.png" alt="Mobil konu" width="320"> |

## Özellikler

- Duyarlı (responsive) tasarım: masaüstü, tablet ve telefon
- MyBB'nin çekirdek sınıf adları ve JavaScript'in kullandığı id/name değerleri korunur: hızlı yanıt, satır içi moderasyon ve diğer yerleşik özellikler çalışmaya devam eder
- Dil paketlerine saygılı: metinler `{$lang->…}` değişkenlerinden gelir
- Sayfaya özel stil dosyaları: her sayfa yalnızca ihtiyaç duyduğu CSS'i yükler
- SVG simge seti (`images/icons.svg`), harici simge kütüphanesi yok

## Kurulum

Gereksinim: MyBB 1.8 (1.8.41 ile test edildi).

### Forum teması

1. `images/` klasörünün içeriğini forumunuzda `images/arduvaz/` klasörüne yükleyin.
2. `jscripts/arduvaz.js` dosyasını forumunuzun `jscripts/` klasörüne yükleyin.
3. Admin CP'de **Templates & Style → Themes → Import a Theme** sayfasından `dist/arduvaz-theme.xml` dosyasını içe aktarın.
4. Temayı varsayılan yapın ya da kullanıcıların seçimine açın.

### Admin CP stili

Admin CP stili ayrı bir depoda: [mybbtr/arduvaz-admin](https://github.com/mybbtr/arduvaz-admin).

## Kaynaktan derleme

Tema kaynağı düz dosyalar halindedir:

```
templates/   şablonlar (her şablon bir .html dosyası)
css/         stil dosyaları
theme.json   tema özellikleri ve stil dosyalarının bağlandığı sayfalar
images/      simgeler ve görseller
jscripts/    arduvaz.js
dist/        içe aktarılmaya hazır tema XML'i
```

`build.php`, bu dosyalardan `dist/arduvaz-theme.xml` dosyasını üretir ve temayı çalışan bir MyBB kurulumuna içe aktarır. MyBB'nin kök dizininde çalıştırılmak üzere yazılmıştır (yol `MYBB_ROOT` sabitindedir):

```sh
php build.php              # XML'i üret ve içe aktar
php build.php --no-import  # yalnızca XML'i üret
```

`deploy.sh`, geliştirme için kullanılan Docker ortamına özeldir: dosyaları yerel MyBB kopyasına aktarır ve `build.php`'yi `mybb` konteynerinde çalıştırır. Yerel kopya yolu `MYBB_SRC` değişkeniyle değiştirilebilir.

Geliştirme notları, statik bırakılan alanlar ve dil değişkeni henüz olmayan metinler [NOTES.md](NOTES.md) dosyasındadır.

## Telif

© 2026 [MyBB.tr](https://mybb.tr). Altbilgideki tema bağlantısı görünür kalmalıdır.
