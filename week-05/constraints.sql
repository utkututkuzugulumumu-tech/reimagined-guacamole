-- Kısıtlar schema.sql dosyasından sonra çalıştırılmalıdır.
-- Kategori adı boş bırakılamaz ve tekrarlanamaz.
ALTER TABLE event_category ALTER COLUMN category_name SET NOT NULL;
ALTER TABLE event_category ADD CONSTRAINT uq_event_category_name UNIQUE (category_name);

-- Üyenin adı, e-posta adresi, katılım tarihi ve durumu zorunludur.
ALTER TABLE member ALTER COLUMN full_name SET NOT NULL;
ALTER TABLE member ALTER COLUMN email SET NOT NULL;
ALTER TABLE member ALTER COLUMN join_date SET NOT NULL;
ALTER TABLE member ALTER COLUMN status SET NOT NULL;
ALTER TABLE member ADD CONSTRAINT uq_member_email UNIQUE (email);

-- Üye durumu yalnızca tanımlı değerlerden biri olabilir.
ALTER TABLE member ADD CONSTRAINT chk_member_status
    CHECK (status IN ('active', 'suspended', 'closed'));

-- Etkinliğin kategori, başlık, tarih, kapasite ve ücret bilgileri zorunludur.
ALTER TABLE event ALTER COLUMN category_id SET NOT NULL;
ALTER TABLE event ALTER COLUMN title SET NOT NULL;
ALTER TABLE event ALTER COLUMN start_date SET NOT NULL;
ALTER TABLE event ALTER COLUMN end_date SET NOT NULL;
ALTER TABLE event ALTER COLUMN capacity SET NOT NULL;
ALTER TABLE event ALTER COLUMN fee SET NOT NULL;
ALTER TABLE event ADD CONSTRAINT chk_event_date_order CHECK (end_date >= start_date);
ALTER TABLE event ADD CONSTRAINT chk_event_capacity_positive CHECK (capacity > 0);
ALTER TABLE event ADD CONSTRAINT chk_event_fee_nonnegative CHECK (fee >= 0);

-- Kayıt için üye, etkinlik, tarih ve durum zorunludur; aynı üye aynı etkinliğe bir kez kaydolabilir.
ALTER TABLE event_registration ALTER COLUMN member_id SET NOT NULL;
ALTER TABLE event_registration ALTER COLUMN event_id SET NOT NULL;
ALTER TABLE event_registration ALTER COLUMN registered_on SET NOT NULL;
ALTER TABLE event_registration ALTER COLUMN registration_status SET NOT NULL;
ALTER TABLE event_registration ADD CONSTRAINT uq_registration_member_event
    UNIQUE (member_id, event_id);
ALTER TABLE event_registration ADD CONSTRAINT chk_registration_status
    CHECK (registration_status IN ('registered', 'cancelled', 'attended'));

-- Foreign key kısıtları anlamlı adlarla ve silme politikalarıyla yeniden oluşturulur.
ALTER TABLE event DROP CONSTRAINT fk_event_category_initial;
ALTER TABLE event ADD CONSTRAINT fk_event_category
    FOREIGN KEY (category_id) REFERENCES event_category(category_id) ON DELETE RESTRICT;
ALTER TABLE event_registration DROP CONSTRAINT fk_registration_member_initial;
ALTER TABLE event_registration ADD CONSTRAINT fk_registration_member
    FOREIGN KEY (member_id) REFERENCES member(member_id) ON DELETE CASCADE;
ALTER TABLE event_registration DROP CONSTRAINT fk_registration_event_initial;
ALTER TABLE event_registration ADD CONSTRAINT fk_registration_event
    FOREIGN KEY (event_id) REFERENCES event(event_id) ON DELETE CASCADE;

-- Mekan bilgisi isteğe bağlıdır; girilmişse boş metin olamaz.
ALTER TABLE event ADD CONSTRAINT chk_event_venue_nonempty
    CHECK (length(btrim(venue)) > 0);
