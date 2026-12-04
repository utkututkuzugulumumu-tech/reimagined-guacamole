# Relational algebra and query results (D1–D6)

The seed data is designed so D4 returns a member without registrations and D6 returns only members registered for every sports event. SQL query results below are derived from the seed rows; run `algebra.sql` in PostgreSQL to verify.

## D1 — Capacity over 50
- **Question:** Kapasitesi 50'den büyük etkinliklerin adları.
- **Algebra:** π title (σ capacity > 50 (event))
- **SQL:** `algebra.sql` D1
- **Result:** Campus Run; Career Talk; Chess Tournament.
- **Tuple calculus:** { t.title | event(t) ∧ t.capacity > 50 }
- **DISTINCT:** Set projection removes duplicates; SQL needs DISTINCT if duplicate titles are possible. In this sample the titles are unique.

## D2 — Registrations with member/event names
- **Question:** Her kayıt için üye adı ve etkinlik adı.
- **Algebra:** π full_name,title (event_registration ⋈ member ⋈ event), joining on member_id and event_id.
- **SQL:** `algebra.sql` D2
- **Result:** 14 joined registration rows.
- **DISTINCT:** Not needed; each registration is a distinct row and repeated names across different registrations are meaningful.

## D3 — Tournament OR workshop registrants
- **Question:** Turnuva ya da atölyeye kayıtlı üyeler.
- **Algebra:** π member_id(σ category=tournament (R⋈E⋈C)) ∪ π member_id(σ category=workshop (R⋈E⋈C))
- **SQL:** `algebra.sql` D3
- **Result:** Derya Arslan, Ece Aydin, Firat Can.
- **DISTINCT:** UNION performs duplicate elimination; no extra DISTINCT is needed.

## D4 — Members with no registrations
- **Question:** Hiçbir etkinliğe kaydolmamış üyeler.
- **Algebra:** π member_id,full_name(member) − π member_id,full_name(member ⋈ event_registration)
- **SQL:** D4a uses EXCEPT; D4b uses NOT EXISTS.
- **Result:** Gokce Oz (member 7).
- **DISTINCT:** EXCEPT uses set semantics. NOT EXISTS returns each member once because member_id is a primary key.

## D5 — Same-city member pairs
- **Question:** Aynı şehirde yaşayan farklı üye çiftleri.
- **Algebra:** ρa(member) ⋈ (a.city=b.city ∧ a.member_id < b.member_id) ρb(member)
- **SQL:** `algebra.sql` D5
- **Result:** Ada–Bora, Ada–Ece, Bora–Ece (Istanbul); Cem–Firat (Ankara).
- **DISTINCT:** Not needed because member_id ordering emits each unordered pair once.

## D6 — All sports events (division)
- **Question:** Spor kategorisindeki tüm etkinliklere kayıtlı üyeler.
- **Algebra:** π member_id,event_id(registration) ÷ π event_id(σ category_name='sports'(event⋈category))
- **SQL:** `algebra.sql` D6 uses double NOT EXISTS. This directly tests whether any required sports event is missing for a member.
- **Result:** Ada Yilmaz and Bora Demir. Cem is the near-miss (two of three sports events) and is excluded.
- **DISTINCT:** Double NOT EXISTS returns each member once; no DISTINCT is required.
