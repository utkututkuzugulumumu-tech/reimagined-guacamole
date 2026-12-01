# Week 05 files

From the repository root, run `sql/schema.sql`, then `week-05/constraints.sql`, then `week-05/violations.sql`, then `week-05/seed.sql`, and finally `week-05/algebra.sql`. The violation script uses a transaction and rolls back its fixture/test data when finished.

The NULL test uses optional `event.venue`: `CHECK (length(btrim(venue)) > 0)` evaluates to UNKNOWN for NULL, and PostgreSQL CHECK constraints reject only FALSE. Therefore NULL is accepted. A separate NOT NULL constraint is needed to reject it. `event.fee` is NOT NULL and its NULL test is expected to fail with SQLSTATE 23502.

The seed includes Gokce Oz without registrations, so D4 returns a non-empty result. Cem Kaya is a near-miss for D6: he is registered for two of the three sports events, so the division query correctly excludes him.

Capture the real PostgreSQL output (do not type or edit it by hand):
```bash
psql -d come381 -f week-05/violations.sql > week-05/violations_output.txt 2>&1
```
