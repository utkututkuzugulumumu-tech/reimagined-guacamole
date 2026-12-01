# AI kullanım kaydı

## Kullanılan araç ve amaç
- Araç: ChatGPT.
- Kullanım: ER modeli, PostgreSQL şeması, kısıtlar, ihlal testleri ve ilişkisel cebir sorgularının taslağını oluşturma ve gözden geçirme.

## D6 için kullanılan tam istem
“Write an SQL query using relational division to find members registered for every event in the sports category. Use the member, event_registration, event, and event_category tables.”

## Üretilen yaklaşım ve kontrol mantığı
Çift NOT EXISTS yaklaşımı kullanılır: Bir üye, spor kategorisindeki en az bir etkinlik için kaydı bulunmuyorsa sonuçtan çıkarılır. Seed verisinde üç sports etkinliği vardır. Ada Yilmaz ve Bora Demir üçünün tamamına kayıtlıdır; Cem Kaya yalnızca ikisine kayıtlıdır ve sorgunun sonucunda bulunmamalıdır.

## Karşı örnek / yanıltıcı durum
Cem Kaya, iki spor etkinliğine kayıtlı olduğu için ilk bakışta “spor etkinliklerine katılan üye” gibi görünebilir. Ancak “tüm spor etkinlikleri” koşulunu sağlamaz. Bu yakın-ıskalama durumu seed verisinde tutulmuştur; D6'nın yalnızca en az bir spor etkinliğine katılanları değil, üçünün tamamına katılanları seçtiğini sınar.

## Çalıştırma ve karşılaştırma durumu
Bu hazırlık ortamında PostgreSQL/psql çalıştırılamadığı için sorgu burada veritabanında yürütülmüş değildir. Sonuç kümesi seed satırları üzerinden mantıksal olarak karşılaştırılmıştır. Teslim öncesinde `week-05/algebra.sql` sorgusunu kendi PostgreSQL veritabanında çalıştırıp terminal sonucunu bu mantıksal beklentiyle karşılaştırın; gerçek çalıştırma sonucu bu kayda ayrıca eklenmelidir.
