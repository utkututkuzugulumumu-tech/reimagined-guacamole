# ON DELETE davranışları

| Foreign key | Ebeveyn → çocuk | Politika | Gerekçe |
|---|---|---|---|
| `fk_event_category` | event_category → event | RESTRICT | Bağlı etkinlik varken kategori silinmesini engeller; önce etkinlikler yeniden sınıflandırılmalıdır. |
| `fk_registration_member` | member → event_registration | CASCADE | Üye silindiğinde ona bağlı kayıtların bağımsız anlamı kalmaz. |
| `fk_registration_event` | event → event_registration | CASCADE | Etkinlik silindiğinde o etkinliğe ait kayıtlar da anlamsız kalır. |

CASCADE seçilen ilişkilerde ebeveyn silinince çocuk kayıtları otomatik silinir. Üye ve etkinlik kayıtlarının önce manuel temizlenmesini zorunlu kılmak yerine CASCADE tercih edilmiştir. Kategori ilişkisinde ise CASCADE etkinliklerin yanlışlıkla topluca silinmesine yol açabileceği için RESTRICT seçilmiştir.

## Üye silme kanıtı (gerçek psql çıktısını ekleyin)

Seed verisinde Ada Yilmaz member_id=1 ve üç kayıt sahibidir. Aşağıdaki sorgu, silme öncesi ve sonrası sayıları aynı transaction içinde gösterir; ROLLBACK test veritabanını eski haline getirir.

```sql
SELECT count(*) AS member_before FROM member WHERE member_id=1;
SELECT count(*) AS registrations_before FROM event_registration WHERE member_id=1;
BEGIN;
DELETE FROM member WHERE member_id=1;
SELECT count(*) AS member_after FROM member WHERE member_id=1;
SELECT count(*) AS registrations_after FROM event_registration WHERE member_id=1;
ROLLBACK;
```

Beklenen sayılar: üye 1 → 0, ilişkili kayıt 3 → 0. Bu satırlar beklenen değerlerdir; kanıt olarak terminalden alınan gerçek psql çıktısı eklenmelidir.

## Etkinlik silme kanıtı (gerçek psql çıktısını ekleyin)

```sql
SELECT count(*) AS event_before FROM event WHERE event_id=1;
SELECT count(*) AS registrations_before FROM event_registration WHERE event_id=1;
BEGIN;
DELETE FROM event WHERE event_id=1;
SELECT count(*) AS event_after FROM event WHERE event_id=1;
SELECT count(*) AS registrations_after FROM event_registration WHERE event_id=1;
ROLLBACK;
```

Beklenen sayılar: etkinlik 1 → 0, ilişkili kayıt 3 → 0. Gerçek terminal çıktısı bu bölümün altına eklenmelidir.

## RESTRICT ve NO ACTION farkı
RESTRICT, bağımlı satır varken ebeveyn silme işlemini anında reddeder. NO ACTION ise foreign key kontrolünü constraint'in kontrol zamanında yapar; constraint DEFERRABLE ve ertelenmişse transaction sonuna kadar bekleyebilir. Bu aralıkta çocuk referansları kaldırılırsa işlem tamamlanabilir. Ertelenmemiş NO ACTION çoğu olağan kullanımda RESTRICT'e benzer görünür.
