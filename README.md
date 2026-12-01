# COME 381 – Week 05 (Ödev 1 + Ödev 2)

**Senaryo:** Üniversite spor ve etkinlik topluluğu. Üyeler farklı etkinliklere kayıt olur; etkinlikler kategoriye göre sınıflandırılır.

Üyeler ve etkinlikler arasındaki M:N ilişki `event_registration` ara tablosuyla kurulur. Bileşik UNIQUE kısıtı aynı üyenin aynı etkinliğe iki kez kaydolmasını önler.

## Çalıştırma sırası

```bash
createdb come381
psql -d come381 -f sql/schema.sql
psql -d come381 -f week-05/constraints.sql
psql -d come381 -f week-05/violations.sql
psql -d come381 -f week-05/seed.sql
psql -d come381 -f week-05/algebra.sql
```

`violations.sql` testleri SAVEPOINT ile birbirinden ayırır ve en sonunda test verilerini geri alır. Bu nedenle `seed.sql`, ihlal testlerinden sonra çalıştırılır.
