# Last Exit Motel · June 1987

A one-month sample from a fictional Nevada motel. Bookings include reservations that overlap June. Tickets and messages are limited to June.

Every row is synthetic. These figures are for practice and demonstration only. Times are local. IDs match across the three formats. Monetary values are in integer US cents. The instructor database has the same filename. Keep it in a separate folder. This sample contains 249 bookings, while the full 1987 database has 2,895.

## Field guide

### rooms (24 rows)

One row per room with its type and default nightly rate.

room_no | room_type | base_rate_cents

### guests (209 rows)

Fictional guest names linked to reservations by guest_id.

guest_id | display_name

### bookings (249 rows)

One reservation per row. A stay includes arrival and excludes departure. Only reservations with status = "stayed" generate room revenue. Nights and revenue cover the whole booking, including dates outside June.

booking_id | room_no | guest_id | arrival | departure | status | channel | nights | nightly_rate_cents | room_revenue_cents

### cafe_tickets (183 rows)

One item type per ticket. The total already includes quantity. Use the room number and sale date to find the matching stay.

ticket_id | sold_at | room_no | item | qty | unit_price_cents | total_cents

### desk_messages (68 rows)

One phone message per row. A room may receive several calls. Count messages separately before combining them with sales.

message_id | recorded_at | room_no | caller | message

## How to use these files

Choose one format. Open the .sqlite database in a SQLite client and run practice.sql, or import individual UTF-8 CSV files into a spreadsheet. The JSON file has one array per table. The schema.sql file records the relationships.

You may use these free files in classes, portfolio projects, tutorials and software demos. Credit Case & Column when sharing your work and identify the data as synthetic. Do not resell the dataset itself.