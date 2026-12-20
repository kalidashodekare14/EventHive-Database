# Database Design & SQL Queries

## Project Overview
EventHive is a PostgreSQL database project for an event management and ticket booking system. Organizers can create events, attendees and organizers can book seats, and stakeholders can track which events have bookings as well as the revenue earned by popular events. This project focuses strictly on the relational database schema and SQL queries, without backend application code or deployment infrastructure.

## Design Considerations
- **Core Schema:** The database is structured around three tables: `users`, `events`, and `booking`.
- **Data Integrity:** Uses `UNIQUE` and `NOT NULL` constraints to enforce valid data types and prevent duplicate or unwanted entries.
- **Querying & Sorting:** Uses `JOIN`, `WHERE`, `AND`, and `ORDER BY` to connect related tables, filter records, and sort results.
- **Aggregation & Reporting:** Uses `GROUP BY`, `HAVING`, `COUNT`, and `SUM` to aggregate records, calculate totals, and filter grouped data.
- **Type Safety:** Uses `ENUM` types for `role` and `status` columns to restrict values to allowed options.
- **Audit Timestamps:** Every table includes `created_at` and `updated_at` timestamps that are populated automatically.
- **Password Storage:** Uses `VARCHAR` for the password column to store pre-hashed password strings instead of plain text.
- **SQL Readability:** All SQL keywords are written in `UPPERCASE` across every table definition and query for clarity and readability.


## Tables and Attributes

### 1. `users`
| Column | Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `id` | `BIGINT` | `PRIMARY KEY`, `AUTO_INCREMENT` | Unique user identifier |
| `full_name` | `VARCHAR(120)` | `NOT NULL` | Full name of the user |
| `email` | `VARCHAR(150)` | `UNIQUE`, `NOT NULL` | Login and contact email |
| `created_at` | `TIMESTAMP` | `DEFAULT CURRENT_TIMESTAMP` | Record creation timestamp |

### 2. `[table_2]`
| Column | Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `id` | `BIGINT` | `PRIMARY KEY` | Unique identifier |
| `user_id` | `BIGINT` | `FOREIGN KEY -> users(id)` | Reference to the owning user |
| `[attribute]` | `[TYPE]` | `[CONSTRAINT]` | Column description |

## Table Relationships
- **1:N (One-to-Many):** `users` -> `[table_2]` (One user can have multiple records, each tied to a single user.)
- **N:1 (Many-to-One):** `[table_2]` -> `users` (Multiple records reference one `users` entry.)
- **M:N (if applicable):** Modeled via `[junction_table]` linking `users` and `[entity_b]`.

## Entity Relationship Diagram (ERD)
[EventHive ERD](https://drawsql.app/teams/kalidash-odekare/diagrams/eventhive-assignment)


## `queries.sql` Explanations

### Query 1: [Query Title]
- **Purpose:** [What the query returns and why it matters.]
- **Key Clauses / Features:** `SELECT`, `JOIN`, `GROUP BY`, `WHERE`.
- **Notes:** [Edge cases, index usage, or performance considerations.]

### Query 2: [Query Title]
- **Purpose:** [Description.]
- **Key Clauses / Features:** [e.g., CTE, subquery, window function, aggregate.]

## Viva Video
- **Video Link:** [Watch Viva Presentation](https://example.com/your-viva-video-link)

## Conclusion
This project establishes a clean, relational, and scalable database schema backed by verified queries. It can be extended later with partitioning, audit logging, and additional analytical views.