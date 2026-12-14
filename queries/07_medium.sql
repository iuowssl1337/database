SELECT o.city, r.room_code, r.title, r.hourly_rate,
 COUNT(b.booking_id) AS completed_bookings,
 ROUND(SUM(EXTRACT(EPOCH FROM (upper(b.period) - lower(b.period))) /
3600.0)::numeric, 2) AS total_hours,
 ROUND(SUM((EXTRACT(EPOCH FROM (upper(b.period) - lower(b.period))) /
3600.0)::numeric * r.hourly_rate), 2) AS total_revenue FROM public.room AS r
JOIN public.office AS o ON o.office_id = r.office_id
JOIN public.booking AS b ON b.room_id = r.room_id
WHERE b.status = 'completed' GROUP BY o.city, r.room_id, r.room_code, r.title,
r.hourly_rate
HAVING COUNT(b.booking_id) > 0
ORDER BY total_revenue DESC, r.room_code ASC;