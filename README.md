# 🇹🇷 Türkçe

## Toolbox Nedir?

Toolbox, günlük SQL Server ve Bilgisayar yönetimi sırasında kullanılan sorguların, bakım scriptlerinin, performans analiz araçlarının, SSMS çözümlerinin, PowerShell otomasyonlarının ve Windows yönetim araçlarının bir araya getirildiği kişisel bir bilgi kütüphanedir.

Bu depo gerçek projelerde ve üretim ortamlarında karşılaşılan sorunların çözümü için hazırlanmış odaklı araçlar ve scriptler içerir.

Scriptleri bilgisayarınıza zarar verme, değişiklik ihtimaline karşı EMİN OLMADAN ÇALIŞTIRMAYINIZ.

## İçerik

### SQL Server Yönetimi

* Veritabanı listeleri
* Login ve kullanıcı raporları
* Veritabanı boyut analizleri
* Yedekleme geçmişi
* SQL Agent Job sorguları
* Yetki analizleri

### Performans Analizi

* En fazla CPU kullanan sorgular
* En fazla IO kullanan sorgular
* Blocking analizleri
* Wait Statistics raporları
* Missing Index analizleri
* Uzun çalışan sorgular

### Bakım ve Operasyon

* Index bakım scriptleri
* Statistics güncelleme scriptleri
* Integrity Check işlemleri
* Temizlik scriptleri
* Arşivleme işlemleri

### SSMS ve Geliştirici Araçları

* SSMS hata çözümleri
* GitHub Copilot çözümleri
* Cache temizleme araçları
* Batch (.bat) scriptleri
* Registry düzeltmeleri

### PowerShell

* SQL Server otomasyonları
* Log toplama araçları
* Yedek yönetimi
* Sunucu yönetim scriptleri

---

## Kullanım Kılavuzu

Bu depodaki birçok script ile aynı ada sahip bir görsel dosyası bulunmaktadır.

Örnek:

```text
fix-copilot.bat
fix-copilot.png
fix-copilot.md

top-cpu-queries.sql
top-cpu-queries.png
top-cpu-queries.md

missing-indexes.sql
missing-indexes.png
missing-indexes.md
```

Aynı isimdeki görsel dosyası ve md dosyası aşağıdaki bilgileri içerir:

* Sorunun açıklaması veya çıktısı
* Kullanım adımları
* Örnek ekran görüntüleri
* Beklenen sonuçlar
* Açıklamalar ve notlar

### Kullanım Adımları

1. Kullanmak istediğiniz scripti bulun.
2. Aynı isimdeki görsel dosyasını açın.
3. Açıklamaları inceleyin.
4. Önce test ortamında çalıştırın.
5. Sonuçları doğruladıktan sonra üretim ortamında kullanın.

### Örnek

```text
ssms/
├── fix-copilot.bat
├── fix-copilot.png
├── fix-copilot.md

performance/
├── top-cpu-queries.sql
├── top-cpu-queries.png
├── top-cpu-queries.md
```

---

## Depo Yapısı

```text
admin/
performance/
maintenance/
ssms/
powershell/
registry/
asp.net/
php/
docs/
```

---

## Uyarı

Buradaki scriptler eğitim ve yardımcı amaçlı paylaşılmaktadır.

Üretim ortamlarında çalıştırmadan önce test ortamında doğrulanması tavsiye edilir.

Bazı scriptler aşağıdaki yetkileri gerektirebilir:

* SQL Server sysadmin yetkisi
* Windows Yönetici yetkisi
* PowerShell çalıştırma izni
* SSMS yönetici erişimi

---

## Repository Structure

```text
admin/
performance/
maintenance/
ssms/
powershell/
registry/
asp.net/
php/
docs/
```

---

## Disclaimer

All scripts are provided as-is.

Always review and test scripts in a non-production environment before executing them on critical systems.

---

## License

MIT License
