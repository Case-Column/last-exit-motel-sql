-- Room 1, June 1987. Predict each result before running the query.
-- A. The night manager's report.
SELECT SUM(t.total_cents) / 100.0 AS night_shift_usd
FROM cafe_tickets AS t
JOIN desk_messages AS m ON m.room_no = t.room_no
WHERE t.room_no = 1;

-- B. The bookkeeper's revision.
SELECT SUM(DISTINCT total_cents) / 100.0 AS revised_usd
FROM cafe_tickets
WHERE room_no = 1;

-- C. For ticket 937, which column changes between rows?
SELECT t.ticket_id, m.message_id, t.item, t.total_cents
FROM cafe_tickets AS t
JOIN desk_messages AS m ON m.room_no = t.room_no
WHERE t.room_no = 1
ORDER BY t.ticket_id, m.message_id;

-- D. What is unique about each sale? Which amounts are repeated?
SELECT ticket_id, sold_at, item, qty, total_cents
FROM cafe_tickets
WHERE room_no = 1
ORDER BY sold_at;

-- Write your own query to reconcile the reports.
