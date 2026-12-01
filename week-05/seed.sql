-- Temiz ve tekrar üretilebilir örnek veri kümesi.
TRUNCATE event_registration, event, member, event_category RESTART IDENTITY CASCADE;
-- 5 kategori: alt sınır veri gereksinimini karşılar.
INSERT INTO event_category (category_name, description) VALUES
 ('sports','Physical and competitive activities'),
 ('workshop','Learning sessions'),
 ('tournament','Competitive multi-round event'),
 ('culture','Cultural and social activities'),
 ('career','Career development activities');
INSERT INTO member (full_name,email,city,join_date,status) VALUES
 ('Ada Yilmaz','ada@example.edu','Istanbul','2026-01-10','active'),
 ('Bora Demir','bora@example.edu','Istanbul','2026-01-12','active'),
 ('Cem Kaya','cem@example.edu','Ankara','2026-02-01','active'),
 ('Derya Arslan','derya@example.edu','Izmir','2026-02-03','suspended'),
 ('Ece Aydin','ece@example.edu','Istanbul','2026-02-05','active'),
 ('Firat Can','firat@example.edu','Ankara','2026-02-07','active'),
 ('Gokce Oz','gokce@example.edu','Bursa','2026-02-09','active');
INSERT INTO event (category_id,title,venue,start_date,end_date,capacity,fee) VALUES
 (1,'Campus Run','Main Campus','2026-04-10','2026-04-10',120,0),
 (1,'Basketball Skills','Sports Hall','2026-04-15','2026-04-15',40,25),
 (1,'Volleyball Night','Sports Hall','2026-04-20','2026-04-20',50,10),
 (2,'SQL Basics Workshop','Lab 2','2026-04-22','2026-04-22',30,0),
 (3,'Chess Tournament','Student Center','2026-04-25','2026-04-26',64,15),
 (2,'Career Talk','Auditorium','2026-05-01','2026-05-01',200,0);
INSERT INTO event_registration (member_id,event_id,registered_on,registration_status) VALUES
 (1,1,'2026-03-01','attended'),(1,2,'2026-03-02','registered'),(1,3,'2026-03-03','registered'),
 (2,1,'2026-03-02','attended'),(2,2,'2026-03-03','registered'),(2,3,'2026-03-04','attended'),
 (3,1,'2026-03-05','registered'),(3,3,'2026-03-06','registered'),
 (4,2,'2026-03-07','cancelled'),(4,4,'2026-03-08','registered'),
 (5,4,'2026-03-09','attended'),(5,5,'2026-03-10','registered'),
 (6,5,'2026-03-11','registered'),(6,6,'2026-03-12','registered');
