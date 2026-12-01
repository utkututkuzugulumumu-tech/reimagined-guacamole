# ON DELETE policies

| Foreign key | Parent → child | Policy | Reason | Why not the alternative? |
|---|---|---|---|---|
| `fk_event_category` | event_category → event | RESTRICT | A category that still has events should not be removed accidentally; reclassify events first. | CASCADE would silently delete the events in that category. |
| `fk_registration_member` | member → event_registration | CASCADE | Registrations depend on the member and have no independent meaning after the member is deleted. | RESTRICT would require manual cleanup before deleting a member. |
| `fk_registration_event` | event → event_registration | CASCADE | Registrations for a deleted event have no continuing meaning. | SET NULL would leave orphan-like registration rows and requires a nullable event_id. |

## CASCADE evidence

Run the following against the seeded database. Ada Yilmaz (member_id 1) has three registrations.

```sql
SELECT count(*) AS member_rows_before FROM member WHERE member_id=1;
SELECT count(*) AS registration_rows_before FROM event_registration WHERE member_id=1;
BEGIN;
DELETE FROM member WHERE member_id=1;
SELECT count(*) AS member_rows_after FROM member WHERE member_id=1;
SELECT count(*) AS registration_rows_after FROM event_registration WHERE member_id=1;
ROLLBACK;
```

Expected counts: member rows 1 → 0; registration rows 3 → 0. Paste the actual psql output after running these commands; expected counts are not represented as captured output.

**RESTRICT vs NO ACTION:** RESTRICT rejects the parent delete immediately if dependent rows exist. NO ACTION checks the foreign-key condition at the end of the statement (or at transaction end when the constraint is deferred), so a deferred constraint may allow the references to be removed before the check.
