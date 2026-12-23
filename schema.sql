create database eventhive


create table users (
  id serial primary key,
  name varchar(100) not null,
  email varchar(255) unique not null,
  password varchar(255) not null,
  role varchar(20) not null default'attendee'
     check(role in ('attendee', 'organizer')),
  created_at timestamp not null default now(),
  updated_at timestamp not null default now()
)


create table events (
  id serial primary key,
  title varchar(200) not null,
  description text not null,
  category varchar(100) not null,
  event_date timestamp not null,
  location varchar(255) not null,
  total_seats int not null
    check (total_seats > 0),
  avaibable_seat int not null,
  price numeric(12, 2) not null
     check (price >= 0),
  organizer_id int not null references users(id),
  created_at timestamp not null default now(),
  updated_at timestamp not null default now(),
  check(
  avaibable_seat >=0 and avaibable_seat <= total_seats
  )
)


create table booking (
  id serial primary key,
  event_id  int not null references events(id),
  attendee_id int not null references users(id),
  tickets_booked int not null check(tickets_booked > 0),
  total_price numeric(12, 2) not null check(total_price >=0),
  status varchar(20) not null default 'confirmed' check (status in ('confirmed', 'cancelled')),
  created_at timestamp not null default now(),
  updated_at timestamp not null default now()
  
)





















CREATE OR REPLACE FUNCTION update_modified_at()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;


-- ============================================
-- 5. UPDATED_AT TRIGGERS
-- ============================================

CREATE TRIGGER users_updated_at
BEFORE UPDATE ON users
FOR EACH ROW
EXECUTE FUNCTION update_modified_at();


CREATE TRIGGER events_updated_at
BEFORE UPDATE ON events
FOR EACH ROW
EXECUTE FUNCTION update_modified_at();


CREATE TRIGGER bookings_updated_at
BEFORE UPDATE ON bookings
FOR EACH ROW
EXECUTE FUNCTION update_modified_at();


-- ============================================
-- 6. EVENT SEAT INITIALIZATION FUNCTION
-- ============================================

CREATE OR REPLACE FUNCTION initialize_event_seats()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    -- Preserve supplied availability when loading sample data.
    IF current_setting('eventhive.load_sample_data', true) = 'on' THEN
        RETURN NEW;
    END IF;

    -- Every new event starts with all seats available.
    NEW.available_seats = NEW.total_seats;

    RETURN NEW;
END;
$$;


-- ============================================
-- 7. EVENT SEAT INITIALIZATION TRIGGER
-- ============================================

CREATE TRIGGER events_initialize_seats
BEFORE INSERT ON events
FOR EACH ROW
EXECUTE FUNCTION initialize_event_seats();


-- ============================================
-- 8. BOOKING VALIDATION AND SEAT MANAGEMENT
-- ============================================

CREATE OR REPLACE FUNCTION manage_booking_seats()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
DECLARE
    event_price NUMERIC(12, 2);
    event_organizer_id INT;
    event_available_seats INT;
BEGIN

    -- Sample data already contains historical seat counts
    -- and original booking prices.
    IF current_setting('eventhive.load_sample_data', true) = 'on' THEN
        RETURN NEW;
    END IF;


    -- New booking
    IF TG_OP = 'INSERT' THEN

        SELECT
            price,
            organizer_id,
            available_seats
        INTO
            event_price,
            event_organizer_id,
            event_available_seats
        FROM events
        WHERE id = NEW.event_id
        FOR UPDATE;

        IF NOT FOUND THEN
            RAISE EXCEPTION 'Event does not exist';
        END IF;

        -- An organizer cannot book their own event.
        IF NEW.attendee_id = event_organizer_id THEN
            RAISE EXCEPTION 'Organizer cannot book their own event';
        END IF;

        -- Reject booking when seats are insufficient.
        IF event_available_seats < NEW.tickets_booked THEN
            RAISE EXCEPTION 'Not enough available seats';
        END IF;

        -- Calculate the original booking price.
        NEW.total_price := NEW.tickets_booked * event_price;

        -- Reserve the seats.
        UPDATE events
        SET available_seats = available_seats - NEW.tickets_booked
        WHERE id = NEW.event_id;

        RETURN NEW;

    END IF;


    -- Booking update
    IF TG_OP = 'UPDATE' THEN

        -- Booking details and original price cannot change.
        IF NEW.event_id IS DISTINCT FROM OLD.event_id
            OR NEW.attendee_id IS DISTINCT FROM OLD.attendee_id
            OR NEW.tickets_booked IS DISTINCT FROM OLD.tickets_booked
            OR NEW.total_price IS DISTINCT FROM OLD.total_price
        THEN
            RAISE EXCEPTION 'Booking details and original price cannot be changed';
        END IF;


        -- Confirmed to cancelled: restore seats.
        IF OLD.status = 'confirmed'
            AND NEW.status = 'cancelled'
        THEN

            UPDATE events
            SET available_seats = available_seats + OLD.tickets_booked
            WHERE id = OLD.event_id;

        END IF;


        -- Cancelled to confirmed: reserve seats again.
        IF OLD.status = 'cancelled'
            AND NEW.status = 'confirmed'
        THEN

            UPDATE events
            SET available_seats = available_seats - OLD.tickets_booked
            WHERE id = OLD.event_id
              AND available_seats >= OLD.tickets_booked;

            IF NOT FOUND THEN
                RAISE EXCEPTION 'Not enough available seats to confirm booking';
            END IF;

        END IF;

        RETURN NEW;

    END IF;

    RETURN NEW;

END;
$$;


-- ============================================
-- 9. BOOKING TRIGGER
-- ============================================

CREATE TRIGGER bookings_manage_seats
BEFORE INSERT OR UPDATE ON bookings
FOR EACH ROW
EXECUTE FUNCTION manage_booking_seats();