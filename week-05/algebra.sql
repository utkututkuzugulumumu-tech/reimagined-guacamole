-- D1: Events with capacity > 50
SELECT DISTINCT title FROM event WHERE capacity > 50 ORDER BY title;
-- D2: Registration/member/event details
SELECT m.full_name, e.title FROM event_registration r
JOIN member m ON m.member_id=r.member_id
JOIN event e ON e.event_id=r.event_id
ORDER BY m.full_name,e.title;
-- D3: Members registered to either a tournament or a workshop (set union)
SELECT full_name FROM member
WHERE member_id IN (
  SELECT r.member_id FROM event_registration r JOIN event e ON e.event_id=r.event_id
  JOIN event_category c ON c.category_id=e.category_id WHERE c.category_name='tournament'
  UNION
  SELECT r.member_id FROM event_registration r JOIN event e ON e.event_id=r.event_id
  JOIN event_category c ON c.category_id=e.category_id WHERE c.category_name='workshop'
) ORDER BY full_name;
-- D4a: Members with no registrations (EXCEPT)
SELECT member_id, full_name FROM member
EXCEPT
SELECT m.member_id,m.full_name FROM member m JOIN event_registration r ON r.member_id=m.member_id
ORDER BY full_name;
-- D4b: Members with no registrations (NOT EXISTS)
SELECT m.member_id,m.full_name FROM member m
WHERE NOT EXISTS (SELECT 1 FROM event_registration r WHERE r.member_id=m.member_id)
ORDER BY full_name;
-- D5: Different members living in the same city (self-join/rename)
SELECT a.full_name AS member_a,b.full_name AS member_b,a.city
FROM member a JOIN member b ON a.city=b.city AND a.member_id<b.member_id
ORDER BY a.city,a.full_name,b.full_name;
-- D6: Members attending/registering for ALL sports-category events (division via double NOT EXISTS)
SELECT m.member_id,m.full_name FROM member m
WHERE NOT EXISTS (
  SELECT e.event_id FROM event e JOIN event_category c ON c.category_id=e.category_id
  WHERE c.category_name='sports'
    AND NOT EXISTS (
      SELECT 1 FROM event_registration r
      WHERE r.member_id=m.member_id AND r.event_id=e.event_id
    )
)
ORDER BY m.full_name;
