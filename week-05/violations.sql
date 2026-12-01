\set VERBOSITY verbose
-- Reset test tables and establish fixtures. Tests below are individually savepoint-isolated.
BEGIN;
TRUNCATE event_registration, event, member, event_category RESTART IDENTITY CASCADE;
INSERT INTO event_category(category_name,description) VALUES ('sports','test category'),('workshop','test category');
INSERT INTO member(full_name,email,city,join_date,status) VALUES ('Test Member','test@example.edu','Istanbul','2026-01-01','active');
INSERT INTO event(category_id,title,venue,start_date,end_date,capacity,fee) VALUES (1,'Valid Event','Hall','2026-04-10','2026-04-10',1,0);
INSERT INTO event_registration(member_id,event_id,registered_on,registration_status) VALUES (1,1,'2026-03-01','registered');

-- T01 | chk_member_status | Expected SQLSTATE 23514
SAVEPOINT t01; INSERT INTO member(full_name,email,city,join_date,status) VALUES ('Bad Status','badstatus@example.edu','Istanbul','2026-01-01','pending'); ROLLBACK TO t01;
-- T02 | uq_member_email | Expected SQLSTATE 23505
SAVEPOINT t02; INSERT INTO member(full_name,email,city,join_date,status) VALUES ('Duplicate Email','test@example.edu','Istanbul','2026-01-01','active'); ROLLBACK TO t02;
-- T03 | chk_event_date_order | Expected SQLSTATE 23514
SAVEPOINT t03; INSERT INTO event(category_id,title,start_date,end_date,capacity,fee) VALUES (1,'Bad Dates','2026-04-12','2026-04-11',10,0); ROLLBACK TO t03;
-- T04 | chk_event_capacity_positive | Expected SQLSTATE 23514
SAVEPOINT t04; INSERT INTO event(category_id,title,start_date,end_date,capacity,fee) VALUES (1,'Zero Capacity','2026-04-10','2026-04-10',0,0); ROLLBACK TO t04;
-- T05 | chk_event_fee_nonnegative | Expected SQLSTATE 23514
SAVEPOINT t05; INSERT INTO event(category_id,title,start_date,end_date,capacity,fee) VALUES (1,'Negative Fee','2026-04-10','2026-04-10',10,-1); ROLLBACK TO t05;
-- T06 | uq_registration_member_event | Expected SQLSTATE 23505
SAVEPOINT t06; INSERT INTO event_registration(member_id,event_id,registered_on,registration_status) VALUES (1,1,'2026-03-02','registered'); ROLLBACK TO t06;
-- T07 | fk_registration_member | Expected SQLSTATE 23503
SAVEPOINT t07; INSERT INTO event_registration(member_id,event_id,registered_on,registration_status) VALUES (999,1,'2026-03-02','registered'); ROLLBACK TO t07;
-- T08 | fk_registration_event | Expected SQLSTATE 23503
SAVEPOINT t08; INSERT INTO event_registration(member_id,event_id,registered_on,registration_status) VALUES (1,999,'2026-03-02','registered'); ROLLBACK TO t08;
-- T09 | fk_registration_member (delete parent) | Expected OK; CASCADE removes child rows
SAVEPOINT t09; DELETE FROM member WHERE member_id=1; ROLLBACK TO t09;
-- T10 | chk_event_capacity_positive | Expected OK (boundary capacity=1)
SAVEPOINT t10; INSERT INTO event(category_id,title,start_date,end_date,capacity,fee) VALUES (1,'Boundary Capacity','2026-04-10','2026-04-10',1,0); ROLLBACK TO t10;
-- T11 | chk_event_date_order | Expected OK (boundary same start/end date)
SAVEPOINT t11; INSERT INTO event(category_id,title,start_date,end_date,capacity,fee) VALUES (1,'Same Day','2026-04-10','2026-04-10',5,0); ROLLBACK TO t11;
-- T12 | chk_event_venue_nonempty | Expected SQLSTATE 23514 (blank venue is not allowed)
SAVEPOINT t12; INSERT INTO event(category_id,title,venue,start_date,end_date,capacity,fee) VALUES (1,'Blank Venue','   ','2026-04-10','2026-04-10',5,0); ROLLBACK TO t12;
-- T13 | chk_event_venue_nonempty | Expected OK: NULL yields UNKNOWN for CHECK, and CHECK rejects only FALSE.
SAVEPOINT t13; INSERT INTO event(category_id,title,venue,start_date,end_date,capacity,fee) VALUES (1,'Optional Venue',NULL,'2026-04-10','2026-04-10',5,0); ROLLBACK TO t13;
-- T14 | event.fee NOT NULL | Expected SQLSTATE 23502
SAVEPOINT t14; INSERT INTO event(category_id,title,start_date,end_date,capacity,fee) VALUES (1,'Null Fee','2026-04-10','2026-04-10',5,NULL); ROLLBACK TO t14;

-- T15 | chk_registration_status | Expected SQLSTATE 23514
SAVEPOINT t15; INSERT INTO event_registration(member_id,event_id,registered_on,registration_status) VALUES (1,1,'2026-03-03','waitlisted'); ROLLBACK TO t15;
-- T16 | uq_event_category_name | Expected SQLSTATE 23505
SAVEPOINT t16; INSERT INTO event_category(category_name,description) VALUES ('sports','duplicate category'); ROLLBACK TO t16;
-- T17 | fk_event_category | Expected SQLSTATE 23503
SAVEPOINT t17; INSERT INTO event(category_id,title,start_date,end_date,capacity,fee) VALUES (999,'Unknown Category','2026-04-10','2026-04-10',5,0); ROLLBACK TO t17;

-- End the isolated test transaction; all fixtures and test writes are discarded.
ROLLBACK;
