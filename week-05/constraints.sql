-- Kısıtlar sql/schema.sql dosyasından sonra çalıştırılmalıdır.
-- Kategori adının boş bırakılmasını engeller.
ALTER TABLE event_category ALTER COLUMN category_name SET NOT NULL;
-- Kategori adlarının benzersiz olmasını sağlar.
ALTER TABLE event_category ADD CONSTRAINT uq_event_category_name UNIQUE (category_name);

-- Üye adının girilmesini zorunlu kılar.
ALTER TABLE member ALTER COLUMN full_name SET NOT NULL;
-- Üye e-posta adresinin girilmesini zorunlu kılar.
ALTER TABLE member ALTER COLUMN email SET NOT NULL;
-- Üyelik başlangıç tarihinin girilmesini zorunlu kılar.
ALTER TABLE member ALTER COLUMN join_date SET NOT NULL;
-- Üye durumunun girilmesini zorunlu kılar.
ALTER TABLE member ALTER COLUMN status SET NOT NULL;
-- Her üyenin e-posta adresinin tekil olmasını sağlar.
ALTER TABLE member ADD CONSTRAINT uq_member_email UNIQUE (email);
-- Üye durumunu izin verilen üç değerle sınırlar.
ALTER TABLE member ADD CONSTRAINT chk_member_status CHECK (status IN ('active', 'suspended', 'closed'));

-- Etkinliğin bir kategoriye bağlı olmasını zorunlu kılar.
ALTER TABLE event ALTER COLUMN category_id SET NOT NULL;
-- Etkinlik başlığının girilmesini zorunlu kılar.
ALTER TABLE event ALTER COLUMN title SET NOT NULL;
-- Etkinlik başlangıç tarihinin girilmesini zorunlu kılar.
ALTER TABLE event ALTER COLUMN start_date SET NOT NULL;
-- Etkinlik bitiş tarihinin girilmesini zorunlu kılar.
ALTER TABLE event ALTER COLUMN end_date SET NOT NULL;
-- Etkinlik kapasitesinin girilmesini zorunlu kılar.
ALTER TABLE event ALTER COLUMN capacity SET NOT NULL;
-- Etkinlik ücretinin girilmesini zorunlu kılar.
ALTER TABLE event ALTER COLUMN fee SET NOT NULL;
-- Bitiş tarihinin başlangıç tarihinden önce olmasını engeller.
ALTER TABLE event ADD CONSTRAINT chk_event_date_order CHECK (end_date >= start_date);
-- Etkinlik kapasitesinin pozitif olmasını zorunlu kılar.
ALTER TABLE event ADD CONSTRAINT chk_event_capacity_positive CHECK (capacity > 0);
-- Negatif etkinlik ücretini engeller.
ALTER TABLE event ADD CONSTRAINT chk_event_fee_nonnegative CHECK (fee >= 0);

-- Kaydın bir üyeye ait olmasını zorunlu kılar.
ALTER TABLE event_registration ALTER COLUMN member_id SET NOT NULL;
-- Kaydın bir etkinliğe ait olmasını zorunlu kılar.
ALTER TABLE event_registration ALTER COLUMN event_id SET NOT NULL;
-- Kayıt tarihinin girilmesini zorunlu kılar.
ALTER TABLE event_registration ALTER COLUMN registered_on SET NOT NULL;
-- Kayıt durumunun girilmesini zorunlu kılar.
ALTER TABLE event_registration ALTER COLUMN registration_status SET NOT NULL;
-- Aynı üyenin aynı etkinliğe birden fazla kaydını engeller.
ALTER TABLE event_registration ADD CONSTRAINT uq_registration_member_event UNIQUE (member_id, event_id);
-- Kayıt durumunu izin verilen değerlerle sınırlar.
ALTER TABLE event_registration ADD CONSTRAINT chk_registration_status CHECK (registration_status IN ('registered', 'cancelled', 'attended'));

-- Eski kategori foreign key'ini kaldırır; yeni kısıt kategori silinmesini bağımlı etkinlik varken engeller.
ALTER TABLE event DROP CONSTRAINT fk_event_category_initial;
ALTER TABLE event ADD CONSTRAINT fk_event_category FOREIGN KEY (category_id) REFERENCES event_category(category_id) ON DELETE RESTRICT;
-- Eski üye foreign key'ini kaldırır; üye silinince ilişkili kayıtları otomatik siler.
ALTER TABLE event_registration DROP CONSTRAINT fk_registration_member_initial;
ALTER TABLE event_registration ADD CONSTRAINT fk_registration_member FOREIGN KEY (member_id) REFERENCES member(member_id) ON DELETE CASCADE;
-- Eski etkinlik foreign key'ini kaldırır; etkinlik silinince ilişkili kayıtları otomatik siler.
ALTER TABLE event_registration DROP CONSTRAINT fk_registration_event_initial;
ALTER TABLE event_registration ADD CONSTRAINT fk_registration_event FOREIGN KEY (event_id) REFERENCES event(event_id) ON DELETE CASCADE;

-- Mekan girilmişse yalnızca boşluklardan oluşmasını engeller; NULL değerini tek başına engellemez.
ALTER TABLE event ADD CONSTRAINT chk_event_venue_nonempty CHECK (length(btrim(venue)) > 0);
