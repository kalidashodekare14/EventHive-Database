-- Query 1
SELECT
  b.id AS booking_id,
  u.name AS attendee_name,
  e.id AS event_id,
  e.title AS event_title,
  b.tickets_booked,
  b.total_price,
  b.status
FROM
  bookings AS b
  INNER JOIN users AS u ON b.attendee_id = u.id
  INNER JOIN events AS e ON b.event_id = e.id
ORDER BY
  booking_id ASC;


-- Query 2
SELECT
  e.id AS event_id,
  title,
  category
FROM
  events AS e
WHERE
  NOT EXISTS (
    SELECT
      1
    FROM
      bookings AS b
    WHERE
      b.event_id = e.id
  )
ORDER BY
  event_id ASC;


-- Query 3
SELECT
  id AS event_id,
  title,
  available_seats,
  price
FROM
  events
WHERE
  category = 'tech'
  AND available_seats > 0
  AND date >= '2027-02-01 09:00:00+06'::timestamptz
ORDER BY
  date,
  event_id ASC;


-- Query 4
SELECT
  e.id AS event_id,
  title,
  count(*) AS confirmed_bookings,
  sum(tickets_booked) as tickets_sold,
  sum(total_price) AS revenue
FROM
  bookings AS b
  INNER JOIN events AS e ON b.event_id = e.id
WHERE
  b.status = 'confirmed'
GROUP BY
  e.id
HAVING
  COUNT(b.id) > 2
ORDER BY
  revenue DESC,
  e.id ASC;