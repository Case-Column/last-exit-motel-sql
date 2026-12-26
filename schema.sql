CREATE TABLE rooms (
 room_no INTEGER PRIMARY KEY,
 room_type TEXT NOT NULL CHECK (room_type IN ('single','double','suite')),
 base_rate_cents INTEGER NOT NULL CHECK (base_rate_cents>0));

CREATE TABLE guests (
 guest_id INTEGER PRIMARY KEY, display_name TEXT UNIQUE NOT NULL);

CREATE TABLE bookings (
 booking_id INTEGER PRIMARY KEY, room_no INTEGER NOT NULL REFERENCES rooms,
 guest_id INTEGER NOT NULL REFERENCES guests,
 arrival TEXT NOT NULL, departure TEXT NOT NULL CHECK (departure>arrival),
 status TEXT NOT NULL CHECK (status IN ('stayed','cancelled','no_show')),
 channel TEXT NOT NULL CHECK (channel IN ('telephone','walk_in','travel_office')),
 nights INTEGER NOT NULL CHECK(nights>0),
 nightly_rate_cents INTEGER NOT NULL CHECK(nightly_rate_cents>0),
 room_revenue_cents INTEGER NOT NULL CHECK(room_revenue_cents>=0));

CREATE TABLE cafe_tickets (
 ticket_id INTEGER PRIMARY KEY, sold_at TEXT NOT NULL,
 room_no INTEGER NOT NULL REFERENCES rooms, item TEXT NOT NULL,
 qty INTEGER NOT NULL CHECK(qty>0),
 unit_price_cents INTEGER NOT NULL CHECK(unit_price_cents>0),
 total_cents INTEGER NOT NULL CHECK(total_cents=qty*unit_price_cents));

CREATE TABLE desk_messages (
 message_id INTEGER PRIMARY KEY, recorded_at TEXT NOT NULL,
 room_no INTEGER NOT NULL REFERENCES rooms, caller TEXT NOT NULL, message TEXT NOT NULL);