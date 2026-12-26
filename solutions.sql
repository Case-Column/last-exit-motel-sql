-- SPOILERS. June sample only.
-- Three tickets at 450, 375 and 375 cents. Each ticket includes quantity.
-- One room matched two messages, duplicating each sale in Report A.
-- Report B kept a repeated price only once, losing a legitimate order.
SELECT COUNT(*) AS tickets, SUM(total_cents) / 100.0 AS actual_usd
FROM cafe_tickets
WHERE room_no = 1;

-- Show the effect on the whole month.
SELECT COUNT(*) AS report_rows, SUM(t.total_cents) / 100.0 AS joined_usd
FROM cafe_tickets AS t JOIN desk_messages AS m ON t.room_no = m.room_no;

-- Aggregate each source to one row per room. The rooms table retains all rooms.
WITH sales AS (
  SELECT room_no, COUNT(*) AS tickets, SUM(total_cents) AS cents
  FROM cafe_tickets GROUP BY room_no
), calls AS (
  SELECT room_no, COUNT(*) AS messages
  FROM desk_messages GROUP BY room_no
)
SELECT r.room_no, COALESCE(s.tickets, 0) AS tickets,
       COALESCE(s.cents, 0) / 100.0 AS sales_usd,
       COALESCE(c.messages, 0) AS messages
FROM rooms AS r
LEFT JOIN sales AS s ON s.room_no = r.room_no
LEFT JOIN calls AS c ON c.room_no = r.room_no
ORDER BY r.room_no;

-- The sum of the room totals must match this independent check.
SELECT COUNT(*) AS tickets, SUM(total_cents) / 100.0 AS actual_usd
FROM cafe_tickets;
