-- What did Room 1 order in June?
SELECT ticket_id, item, qty, total_cents / 100.0 AS usd
FROM cafe_tickets
WHERE room_no = 1
ORDER BY sold_at;

-- How much revenue did each café item generate?
SELECT item, SUM(qty) AS units,
       ROUND(SUM(total_cents) / 100.0, 2) AS sales_usd
FROM cafe_tickets
GROUP BY item
ORDER BY sales_usd DESC, item;

-- Which rooms had the fewest calls?
WITH counts AS (
  SELECT r.room_no, COUNT(m.message_id) AS calls
  FROM rooms AS r
  LEFT JOIN desk_messages AS m ON r.room_no = m.room_no
  GROUP BY r.room_no
)
SELECT room_no, calls FROM counts
WHERE calls = (SELECT MIN(calls) FROM counts)
ORDER BY room_no;