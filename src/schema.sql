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

