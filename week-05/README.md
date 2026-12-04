# Week 05 — Kısıtlar ve ilişkisel cebir

## Çalıştırma sırası
Repo kök dizininde PostgreSQL veritabanı hazırlandıktan sonra:
1. `psql -d come381 -f sql/schema.sql`
2. `psql -d come381 -f week-05/constraints.sql`
3. `psql -d come381 -f week-05/seed.sql`
4. `psql -d come381 -f week-05/violations.sql`
5. `psql -d come381 -f week-05/algebra.sql`

`violations.sql` kendi test verisini transaction içinde kurar ve sonunda ROLLBACK ile temizler. Seed verisini tekrar yüklemek için seed.sql yeniden çalıştırılabilir.

## NULL testi
`event.venue` alanında `CHECK (length(btrim(venue)) > 0)` kullanılır. venue NULL olduğunda ifade FALSE değil UNKNOWN olur; PostgreSQL CHECK yalnızca FALSE sonucunu reddettiği için NULL kabul edilir. NULL değerini de reddetmek için ayrıca NOT NULL gerekir. Buna karşılık event.fee alanı NOT NULL olduğundan NULL fee testi SQLSTATE 23502 ile reddedilir.

## Beklenmeyen sonuç ve çıkarım
İlk tasarımda venue alanındaki CHECK kısıtının NULL değerini de reddedeceği varsayılabilir. Ancak CHECK ifadesinin UNKNOWN sonucu ihlal sayılmaz. Bu nedenle boş metin testi ile NULL testi farklı sonuç verir. Çıkarım: bir alanın boş metin olmamasını sağlamak, alanın NULL olamayacağını garanti etmez; gereksinime göre NOT NULL ayrıca tanımlanmalıdır.

## Veri kümesi ve sorgu kontrolü
Seed verisinde 5 kategori, 7 üye, 6 etkinlik ve 14 kayıt bulunur. D4 için Gokce Oz'un hiç kaydı yoktur. D6 için üç sports etkinliğinin tamamına Ada Yilmaz ve Bora Demir kayıtlıdır; Cem Kaya yalnızca ikisine kayıtlı olduğundan sonuçta yer almamalıdır.

## Gerçek çıktıların alınması
Komut çıktısını dosyaya yönlendirmek için:
```bash
psql -d come381 -f week-05/violations.sql > week-05/violations_output.txt 2>&1
```
CASCADE kanıtı için on_delete.md içindeki sorguları çalıştırıp terminal çıktısını oraya ekleyin. Beklenen sonuç açıklamaları gerçek psql çıktısı yerine geçmez.
