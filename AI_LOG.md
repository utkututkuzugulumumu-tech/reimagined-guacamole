# AI usage log

## Ödev 1
- Tool: ChatGPT.
- Used for: drafting and reviewing the ER model, PostgreSQL schema, and project documentation.

## Ödev 2
- Tool: ChatGPT.
- D6 prompt: “Write an SQL query using relational division to find members registered for every event in the sports category. Use the member, event_registration, event, and event_category tables.”
- Candidate query: double NOT EXISTS. It excludes a member whenever at least one sports event exists for which that member has no registration.
- Data check: the seed contains three sports events. Ada Yilmaz and Bora Demir are registered for all three; Cem Kaya is registered for two and is the near-miss case.
- Execution status: PostgreSQL/psql was not available in the preparation environment. The SQL was reviewed logically but not executed against PostgreSQL here. Run the documented commands and compare the actual output before submitting.
