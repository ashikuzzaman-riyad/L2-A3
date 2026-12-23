# EventHive — Database Design & SQL Queries

**Batch 8 · Assignment 3 · PostgreSQL**

## Project Overview

EventHive is a simple event management database project built with PostgreSQL.

The main purpose of this project is to store and manage users, events, and ticket bookings. It also keeps track of available seats and booking information.

For this assignment, I designed the database with three tables and wrote SQL queries to get different types of information from the database.

## Entity Relationship Diagram (ERD)

[View EventHive ERD](https://viewer.diagrams.net/?tags=%7B%7D&lightbox=1&viewer-ui=modern&highlight=0000ff&edit=_blank&layers=1&nav=1&title=my.drawio&dark=auto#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)

## Database Schema

I created three tables for this project:

| Table | Fields |
|---|---|
| `users` | id, name, email, password, role, created_at, updated_at |
| `events` | id, title, description, category, event_date, location, total_seats, available_seats, price, organizer_id, created_at, updated_at |
| `bookings` | id, event_id, attendee_id, tickets_booked, total_price, status, created_at, updated_at |

### Relationships

The tables are connected using primary keys and foreign keys.

| Parent Table | Child Table | Relationship | Foreign Key |
|---|---|---|---|
| users | events | One-to-Many (1:N) | events.organizer_id |
| users | bookings | One-to-Many (1:N) | bookings.attendee_id |
| events | bookings | One-to-Many (1:N) | bookings.event_id |

A user can organize multiple events and make multiple bookings.

An event can also have multiple bookings. Through the `bookings` table, users and events have a many-to-many relationship for event attendance.

## Business Rules

I followed these rules while designing the database:

- Each table has its own primary key named `id`.
- Every table has `created_at` and `updated_at` columns.
- Each user's email address must be unique.
- User passwords should be stored in hashed form.
- A user can have either the `attendee` or `organizer` role.
- The default role is `attendee`.
- Each event belongs to one organizer.
- An organizer cannot book their own event.
- Total seats must be greater than zero.
- Available seats cannot be less than zero or greater than total seats.
- All seats are available when an event is first created.
- Event prices cannot be negative.
- A booking must contain at least one ticket.
- Booking status can be either `confirmed` or `cancelled`.
- The default booking status is `confirmed`.
- A confirmed booking reduces the available seats.
- When a booking is cancelled, the seats are added back.
- Cancelled bookings are kept in the database instead of being deleted.
- The booking total price remains the same even if the event price changes later.
- Cancelled bookings are not included in sales and revenue calculations.
- Required columns cannot contain NULL values.
- The `updated_at` value should change when a record is updated.

## SQL Queries

I wrote four SQL queries in the `queries.sql` file to complete the assignment requirements.

| Query | What it does | SQL Concepts |
|---|---|---|
| Query 1 | Shows all booking information, including cancelled bookings. | INNER JOIN, ORDER BY |
| Query 2 | Finds events that have never been booked. | NOT EXISTS, ORDER BY |
| Query 3 | Finds available tech events from a specific date and time. | WHERE, AND, ORDER BY |
| Query 4 | Shows confirmed bookings, tickets sold, and revenue for events with more than two confirmed bookings. | WHERE, GROUP BY, HAVING, COUNT, SUM |

### Query 1 — Booking History

This query shows the booking ID, attendee name, event ID, event title, number of tickets, total booking price, and booking status.

I used `INNER JOIN` to get the related information from the `users`, `events`, and `bookings` tables.

Both confirmed and cancelled bookings are included.

### Query 2 — Events Without Bookings

This query finds events that have no booking records.

I used `NOT EXISTS` to check whether an event has any related booking in the `bookings` table.

Even cancelled bookings are considered booking records.

### Query 3 — Available Tech Events

This query finds events from the `tech` category that still have available seats.

It only returns events starting from `2027-02-01 09:00:00+06`.

I used `WHERE` conditions to filter the events and `ORDER BY` to sort them by event date and event ID.

### Query 4 — Booking Summary and Revenue

This query shows a summary of confirmed bookings for each event.

It returns:

- Event ID and event title.
- Total number of confirmed bookings.
- Total tickets sold.
- Total revenue.

I used `COUNT()` to count bookings and `SUM()` to calculate tickets and revenue.

The `HAVING` clause filters out events with two or fewer confirmed bookings.

Finally, the results are sorted by revenue in descending order and event ID in ascending order.

## How to Run

Follow these steps to run the SQL queries:

1. Clone or download the repository.
2. Create a PostgreSQL database named `eventhive`.
3. Create the three tables: `users`, `events`, and `bookings`.
4. Insert the sample data provided with the assignment.
5. Open the `queries.sql` file and execute the queries.

You can also run the file directly from the terminal:

```bash
psql -d eventhive -f queries.sql
```

Alternatively, you can use pgAdmin or any other PostgreSQL client.

## 🎥 Viva Video

I have included the video links for the four viva topics below.

## 📚 Viva Topics

| No. | Topic | Video Link |
|:---:|---|---|
| 1 | Primary Keys | [Watch Video](https://drive.google.com/file/d/1kVnFPJU21J69SmTC6UxrnWU_XBrgexN6/view?usp=drive_link) |
| 2 | Foreign Keys | [Watch Video](https://drive.google.com/file/d/1Oo1asLcYQgr3EcZbQxdHm17CxjKNP-Ei/view?usp=drive_link) |
| 3 | WHERE vs HAVING | [Watch Video](https://drive.google.com/file/d/1G0aEbYAwLzeHJDOyS9ODeF-a1wFrzQGl/view?usp=drive_link) |
| 4 | INNER JOIN vs LEFT JOIN | [Watch Video](https://drive.google.com/file/d/1gqBzwirmoN3qZn62axZiAP8tgnjgt_o_/view?usp=drive_link) |

## What I Learned

While completing this assignment, I learned how to:

- Design a database using an ER diagram.
- Create tables with primary keys and foreign keys.
- Understand one-to-many and many-to-many relationships.
- Write SQL queries using different types of JOINs.
- Use `NOT EXISTS` to find records without related data.
- Filter data using `WHERE`.
- Group data using `GROUP BY`.
- Filter grouped results using `HAVING`.
- Use `COUNT()` and `SUM()` for calculations.
- Sort query results using `ORDER BY`.

## Author

**MD Ashikuzzaman Riyad**

**Project:** EventHive — Database Design & SQL Queries

**Technologies:** PostgreSQL | SQL | DrawSQL