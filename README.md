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

| Column       | Type                            | Constraints                      | Description                                |
| :----------- | :------------------------------ | :------------------------------- | :----------------------------------------- |
| `id`         | `SERIAL`                        | `PRIMARY KEY`                    | Unique identifier for each user            |
| `name`       | `VARCHAR(255)`                  | `NOT NULL`                       | Full name of the user                      |
| `email`      | `VARCHAR(255)`                  | `UNIQUE`, `NOT NULL`             | Unique email address for login and contact |
| `password`   | `VARCHAR(255)`                  | `NOT NULL`                       | Hashed password string                     |
| `role`       | `ENUM('attendee', 'organizer')` | `NOT NULL`, `DEFAULT 'attendee'` | Role of the user in the system             |
| `created_at` | `TIMESTAMPTZ`                   | `NOT NULL`, `DEFAULT NOW()`      | Record creation timestamp                  |
| `updated_at` | `TIMESTAMPTZ`                   | `NOT NULL`, `DEFAULT NOW()`      | Record last update timestamp               |

### 2. `events`

| Column            | Type             | Constraints                            | Description                                   |
| :---------------- | :--------------- | :------------------------------------- | :-------------------------------------------- |
| `id`              | `SERIAL`         | `PRIMARY KEY`                          | Unique identifier for each event              |
| `title`           | `VARCHAR(255)`   | `NOT NULL`                             | Title or name of the event                    |
| `description`     | `TEXT`           | `NOT NULL`                             | Detailed description of the event             |
| `category`        | `VARCHAR(255)`   | `NOT NULL`                             | Event category (e.g., Workshop, Concert)      |
| `date`            | `DATE`           | `NOT NULL`                             | Scheduled date of the event                   |
| `location`        | `VARCHAR(255)`   | `NOT NULL`                             | Venue or location of the event                |
| `total_seats`     | `INT`            | `NOT NULL`                             | Total number of seats available for the event |
| `available_seats` | `INT`            | `NOT NULL`                             | Number of remaining unbooked seats            |
| `price`           | `DECIMAL(10, 2)` | `NOT NULL`                             | Ticket price per seat                         |
| `organizer_id`    | `INT`            | `NOT NULL`, `FOREIGN KEY -> users(id)` | ID of the organizer who created the event     |
| `created_at`      | `TIMESTAMPTZ`    | `NOT NULL`, `DEFAULT NOW()`            | Record creation timestamp                     |
| `updated_at`      | `TIMESTAMPTZ`    | `NOT NULL`, `DEFAULT NOW()`            | Record last update timestamp                  |

### 3. `bookings`

| Column           | Type                             | Constraints                             | Description                                |
| :--------------- | :------------------------------- | :-------------------------------------- | :----------------------------------------- |
| `id`             | `SERIAL`                         | `PRIMARY KEY`                           | Unique identifier for each booking         |
| `event_id`       | `INT`                            | `NOT NULL`, `FOREIGN KEY -> events(id)` | ID of the booked event                     |
| `attendee_id`    | `INT`                            | `NOT NULL`, `FOREIGN KEY -> users(id)`  | ID of the user making the booking          |
| `tickets_booked` | `INT`                            | `NOT NULL`                              | Number of tickets reserved in this booking |
| `total_price`    | `DECIMAL(10, 2)`                 | `NOT NULL`                              | Total cost for the booked tickets          |
| `status`         | `ENUM('confirmed', 'cancelled')` | `NOT NULL`, `DEFAULT 'confirmed'`                              | Current status of the booking              |
| `created_at`     | `TIMESTAMPTZ`                    | `NOT NULL`, `DEFAULT NOW()`             | Record creation timestamp                  |
| `updated_at`     | `TIMESTAMPTZ`                    | `NOT NULL`, `DEFAULT NOW()`             | Record last update timestamp               |

## Table Relationships

| Relationship            | Forward | Reverse | Meaning                                                                  |
| ----------------------- | :-----: | :-----: | ------------------------------------------------------------------------ |
| User organizes events   |   1:N   |   N:1   | An organizer can run zero or more events. Each event has one organizer.  |
| User makes bookings     |   1:N   |   N:1   | A user can make zero or more bookings. Each booking belongs to one user. |
| Event receives bookings |   1:N   |   N:1   | An event can have zero or more bookings. Each booking is for one event.  |

## Entity Relationship Diagram (ERD)

[EventHive ERD](https://drawsql.app/teams/kalidash-odekare/diagrams/eventhive-assignment)

## `queries.sql` Explanations

### Query 1: Booking history

- **Requirement:** Return the booking ID, attendee name, event ID, event title, ticket quantity, original booking total, and status for every booking, including cancelled bookings, ordered by booking ID from lowest to highest.

- **Explanation:** Queries the `bookings` table and joins `users` and `events` via `attendee_id` and `event_id` using `INNER JOIN`. It selects `booking_id`, `attendee_name`, `event_id`, `event_title`, `tickets_booked`, `total_price`, and `status`, then sorts the rows by `booking_id` in ascending order.

### Query 2: Events with no booking history

- **Requirement:** Find events that have never received a booking (events with only cancelled bookings still count as having booking history). Return the event ID, title, and category ordered by event ID in ascending order.

- **Explanation:** Queries the `events` table and selects `event_id`, `title`, and `category`. It filters rows using `WHERE NOT EXISTS` with a correlated subquery on `bookings` matching `bookings.event_id = events.id`, returning only events with no booking records, then sorts the results by `event_id` in ascending order.

### Query 3: Available tech events

- **Requirement:** Find events in the tech category that have at least one available seat and start on or after 1 February 2027 at 09:00 in Dhaka (`2027-02-01 09:00:00+06`), using this fixed cutoff regardless of when the query runs. Return `event_id`, `title`, `available_seats`, and `price`, sorted by start time and then `event_id` in ascending order.

- **Explanation:** Queries the `events` table and selects `event_id`, `title`, `available_seats`, and `price`. Uses `WHERE` and `AND` to filter for rows where `category = 'tech'`, `available_seats > 0` (at least one available seat), and `date >= '2027-02-01 09:00:00+06'`, then sorts the results with `ORDER BY date ASC, event_id ASC`.

### Query 4: Ticket sales and revenue

- **Requirement:** Report only events with more than two confirmed bookings. For each qualifying event, show its ID, title, number of confirmed bookings, total tickets sold, and revenue from confirmed bookings. Keep events with the same title separate. Show the highest revenue first, and if two events have the same revenue, show the smaller event ID first.

- **Explanation:** Queries the `bookings` table and joins it with `events` using `INNER JOIN` on `bookings.event_id = events.id`. It filters for confirmed records with `WHERE bookings.status = 'confirmed'`, then groups rows by `events.id` and `events.title` (`GROUP BY`) so events with the same title remain separate. Aggregate functions calculate `COUNT(bookings.id)` as `confirmed_bookings`, `SUM(bookings.tickets_booked)` as `tickets_sold`, and `SUM(bookings.total_price)` as `revenue`. It uses `HAVING COUNT(bookings.id) > 2` to keep only qualifying events, and sorts the output with `ORDER BY revenue DESC, event_id ASC`.

## Viva Video

- **Video Link:** [Watch Viva Presentation](https://drive.google.com/drive/folders/165zENoproKZFG0uYJlbjhPPQKASz8c9-?usp=drive_link)

## Conclusion

This project delivers a structured PostgreSQL schema and verified SQL queries for event management and ticket booking. It provides reliable data integrity and clear reporting for bookings, seat availability, and event revenue.
