# ER Diagram

```mermaid
erDiagram
    EVENT_CATEGORY ||--o{ EVENT : categorizes
    MEMBER ||--o{ EVENT_REGISTRATION : registers
    EVENT ||--o{ EVENT_REGISTRATION : receives
    EVENT_CATEGORY {
        int category_id PK
        string category_name UK
        string description
    }
    MEMBER {
        int member_id PK
        string full_name
        string email UK
        string city
        date join_date
        string status
    }
    EVENT {
        int event_id PK
        int category_id FK
        string title
        string venue
        date start_date
        date end_date
        int capacity
        numeric fee
    }
    EVENT_REGISTRATION {
        int registration_id PK
        int member_id FK
        int event_id FK
        date registered_on
        string registration_status
    }
```
