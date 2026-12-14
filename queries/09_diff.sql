WITH completed_revenue AS (
 SELECT r.office_id, COUNT(b.booking_id) AS bookings_count, SUM(ROUND((EXTRACT(EPOCH FROM
(upper(b.period) -
lower(b.period))) / 3600.0)::numeric * r.hourly_rate, 2)) AS total_revenue
 FROM public.booking AS b
 JOIN public.room AS r ON r.room_id = b.room_id
 WHERE b.status = 'completed'
 GROUP BY r.office_id
)
SELECT o.code AS office_code, o.city,
 COALESCE(cr.bookings_count, 0) AS bookings_count,
 COALESCE(cr.total_revenue, 0.00) AS total_revenue,
 DENSE_RANK() OVER (ORDER BY COALESCE(cr.total_revenue, 0.00) DESC)
AS revenue_rank
FROM public.office AS o
LEFT JOIN completed_revenue AS cr ON cr.office_id = o.office_id
ORDER BY revenue_rank ASC, o.code ASC;
