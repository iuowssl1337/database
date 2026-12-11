WITH member_usage AS (
 SELECT m.member_id, m.full_name, m.membership_tier,
 COUNT(b.booking_id) AS bookings_count,
 ROUND(SUM(EXTRACT(EPOCH FROM (upper(b.period) - lower(b.period))) / 3600.0)::numeric, 2) AS
total_hours,
 RANK() OVER (PARTITION BY m.membership_tier ORDER BY SUM(EXTRACT(EPOCH FROM
(upper(b.period) - lower(b.period)))) DESC) AS tier_rank
 FROM public.member AS m
 JOIN public.booking AS b ON b.member_id = m.member_id
 WHERE b.status = 'completed'
 GROUP BY m.member_id, m.full_name, m.membership_tier )
SELECT membership_tier, full_name, bookings_count, total_hours
FROM member_usage
WHERE tier_rank = 1
ORDER BY total_hours DESC, full_name ASC;