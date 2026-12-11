SELECT status, COUNT(booking_id) AS total_bookings, ROUND(AVG(attendees),
2) AS avg_attendees,
 MIN(attendees) AS min_attendees, MAX(attendees) AS max_attendees
FROM public.booking
GROUP BY status
ORDER BY total_bookings DESC;
