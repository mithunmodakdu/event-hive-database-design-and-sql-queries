-- Query 1
-- Booking history: every booking with booking ID, attendee’s name, event ID, event title, ticket quantity, original booking total, and status.
-- INNER JOIN across all three tables, order by booking ID from lowest to highest.
SELECT
  b.id AS booking_id,
  u.name AS attendee_name,
  e.id AS event_id,
  e.title AS event_title,
  b.tickets_booked AS tickets_booked,
  b.total_price AS total_price,
  b.status AS status
FROM
  bookings AS b
  INNER JOIN users AS u ON b.attendee_id = u.id
  INNER JOIN events AS e ON b.event_id = e.id
ORDER BY
  b.id ASC;

-- Query 2
-- Events that have never received a booking.
-- NOT EXISTS ensures returned events do not exist in the booking history,
-- cancelled bookings still has booking history.
SELECT
  e.id AS event_id,
  e.title as title,
  e.category as category
FROM
  events e
WHERE
  NOT EXISTS (
    SELECT
      *
    FROM
      bookings b
    WHERE
      b.event_id = e.id
  )
ORDER BY
  e.id ASC;


-- Query 3
-- Filter tech category events that have available seats and start on or after the fixed cutoff date and time with timezone.
-- Return events records sorted by both date and event ID in ascending order
SELECT
  id as event_id, title, available_seats, price
FROM
  events
WHERE
  category = 'tech'
  AND available_seats > 0
  AND date >= '2027-02-01 09:00:00+06'
ORDER BY date ASC, id ASC;


-- Query 4
-- Filter event wise confirmed bookings and calculate total tickets sold and revenue for each event.
-- Show only events with more than two confirmed bookings, sorted by revenue descending and event ID ascending.
SELECT
  e.id AS event_id,
  e.title AS title,
  COUNT(b.id) AS confirmed_bookings,
  SUM(b.tickets_booked) AS tickets_sold,
  SUM(b.total_price) AS revenue
FROM
  events e
  INNER JOIN bookings b ON e.id = b.event_id
WHERE
  b.status = 'confirmed'
GROUP BY
  e.id,
  e.title
HAVING
  COUNT(b.id) > 2
ORDER BY
  revenue DESC,
  event_id ASC;