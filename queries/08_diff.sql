WITH ordered_bookings AS (
 SELECT b.booking_id, r.room_code, r.title,
 lower(b.period) AS start_time, upper(b.period) AS end_time, LAG(upper(b.period)) OVER
(PARTITION BY b.room_id ORDER BY lower(b.period) ASC) AS prev_end_time
 FROM public.booking AS b
 JOIN public.room AS r ON r.room_id = b.room_id
 WHERE b.status <> 'cancelled'
)
SELECT booking_id, room_code, title, to_char(start_time, 'DD.MM.YYYY HH24:MI') AS start_time,
to_char(end_time, 'DD.MM.YYYY HH24:MI') AS end_time, to_char(prev_end_time, 'DD.MM.YYYY
HH24:MI') AS prev_end_time,
 ROUND(EXTRACT(EPOCH FROM (start_time - prev_end_time)) / 3600.0, 2)
AS idle_hours_since_prev
FROM ordered_bookings
WHERE prev_end_time IS NOT NULL
ORDER BY room_code ASC, start_time ASC;