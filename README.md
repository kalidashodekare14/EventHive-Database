# EventHive - Database Design & SQL Queries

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
| `id` | `SERIAL` | `PRIMARY KEY` | Unique identifier for each user |
| `name` | `VARCHAR(255)` | `NOT NULL` | Full name of the user |
| `email` | `VARCHAR(255)` | `UNIQUE`, `NOT NULL` | Unique email address for login and contact |
| `password` | `VARCHAR(255)` | `NOT NULL` | Hashed password string |
| `role` | `ENUM('attendee', 'organizer')` | `NOT NULL`, `DEFAULT 'attendee'` | Role of the user in the system |
| `created_at` | `TIMESTAMPTZ` | `NOT NULL`, `DEFAULT NOW()` | Record creation timestamp |
| `updated_at` | `TIMESTAMPTZ` | `NOT NULL`, `DEFAULT NOW()` | Record last update timestamp |

### 2. `events`
| Column | Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `id` | `SERIAL` | `PRIMARY KEY` | Unique identifier for each event |
| `title` | `VARCHAR(255)` | `NOT NULL` | Title or name of the event |
| `description` | `TEXT` | `NOT NULL` | Detailed description of the event |
| `category` | `VARCHAR(255)` | `NOT NULL` | Event category (e.g., Workshop, Concert) |
| `date` | `DATE` | `NOT NULL` | Scheduled date of the event |
| `location` | `VARCHAR(255)` | `NOT NULL` | Venue or location of the event |
| `total_seats` | `INT` | `NOT NULL` | Total number of seats available for the event |
| `available_seats` | `INT` | `NOT NULL` | Number of remaining unbooked seats |
| `price` | `DECIMAL(10, 2)` | `NOT NULL` | Ticket price per seat |
| `organizer_id` | `INT` | `NOT NULL`, `FOREIGN KEY -> users(id)` | ID of the organizer who created the event |
| `created_at` | `TIMESTAMPTZ` | `NOT NULL`, `DEFAULT NOW()` | Record creation timestamp |
| `updated_at` | `TIMESTAMPTZ` | `NOT NULL`, `DEFAULT NOW()` | Record last update timestamp |

### 3. `bookings`
| Column | Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `id` | `SERIAL` | `PRIMARY KEY` | Unique identifier for each booking |
| `event_id` | `INT` | `NOT NULL`, `FOREIGN KEY -> events(id)` | ID of the booked event |
| `attendee_id` | `INT` | `NOT NULL`, `FOREIGN KEY -> users(id)` | ID of the user making the booking |
| `tickets_booked` | `INT` | `NOT NULL` | Number of tickets reserved in this booking |
| `total_price` | `DECIMAL(10, 2)` | `NOT NULL` | Total cost for the booked tickets |
| `status` | `ENUM('confirmed', 'cancelled')` | `NOT NULL` | Current status of the booking |
| `created_at` | `TIMESTAMPTZ` | `NOT NULL`, `DEFAULT NOW()` | Record creation timestamp |
| `updated_at` | `TIMESTAMPTZ` | `NOT NULL`, `DEFAULT NOW()` | Record last update timestamp |


## Table Relationships
| Relationship | Forward | Reverse | Meaning |
|---|:---:|:---:|---|
| User organizes events | 1:N | N:1 | An organizer can run zero or more events. Each event has one organizer. |
| User makes bookings | 1:N | N:1 | A user can make zero or more bookings. Each booking belongs to one user. |
| Event receives bookings | 1:N | N:1 | An event can have zero or more bookings. Each booking is for one event. |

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