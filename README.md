# EventHive — Database Design & SQL Queries

## Project Overview

EventHive is a PostgreSQL database project for an event booking platform.

It stores users, events, and bookings. Organizers can create events, and users can book tickets for events.

The database also tracks ticket availability, booking status, and revenue.

## Database Tables

The database contains three tables:

1. **users** — Stores attendee and organizer information.
2. **events** — Stores event information, seat capacity, ticket price, and organizer details.
3. **bookings** — Stores ticket bookings, attendee information, booking totals, and status.

## Design Considerations

- Primary keys uniquely identify every row.
- Foreign keys maintain valid relationships between tables.
- Email addresses must be unique.
- User roles are restricted to attendee and organizer.
- Booking statuses are restricted to confirmed and cancelled.
- Event capacity must be greater than zero.
- Available seats must stay between zero and total capacity.
- Ticket prices cannot be negative.
- Booking totals preserve the ticket price at the time of booking.
- Confirmed bookings reduce available seats.
- Cancelling a booking restores the reserved seats.
- All three tables contain automatically populated created_at and updated_at timestamps.
- Functions and triggers automate timestamp updates and booking-related seat management.

## Table Relationships

| Relationship | Type | Meaning |
|---|---|---|
| Users → Events | 1:N | One organizer can create multiple events. |
| Users → Bookings | 1:N | One user can make multiple bookings. |
| Events → Bookings | 1:N | One event can receive multiple bookings. |
| Users ↔ Events | M:N | Users can attend multiple events, and events can have multiple attendees through bookings. |

The bookings table works as the intermediate table for the many-to-many relationship.

## Database Setup

The `schema.sql` file contains:

- Three database table definitions.
- Primary keys and foreign keys.
- NOT NULL, UNIQUE, DEFAULT, and CHECK constraints.
- Functions and triggers for updated_at.
- Event seat initialization.
- Booking validation and seat management.

The sample data is provided in `QUERY.md`.

## SQL Queries

All four required queries are available in `queries.sql`.

### Query 1: Booking History

Uses INNER JOIN to retrieve every booking with the attendee's name and event title.

Cancelled bookings are also included.

### Query 2: Events with No Booking History

Uses NOT EXISTS to find events that have never received a booking.

An event with only cancelled bookings is still considered booked.

### Query 3: Available Tech Events

Uses WHERE, AND, and ORDER BY to find available tech events starting on or after the specified date and time.

### Query 4: Ticket Sales and Revenue

Uses WHERE, GROUP BY, HAVING, COUNT, and SUM to calculate confirmed bookings, tickets sold, and revenue.

Cancelled bookings are excluded from the calculations.

## ERD

Add your public ERD link here:

[EventHive Entity Relationship Diagram](YOUR_ERD_LINK)

## Viva Video

Add your publicly accessible viva video link here:

[EventHive Viva Video](YOUR_VIVA_VIDEO_LINK)

## Conclusion

EventHive demonstrates relational database design, data integrity, SQL joins, existence checks, filtering, aggregation, and PostgreSQL functions and triggers.

