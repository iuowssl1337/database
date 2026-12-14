SELECT b.booking_id, o.city, o.code AS office_code, r.room_code, r.title AS room_title,
 m.full_name AS resident_name, to_char(lower(b.period), 'DD.MM.YYYY HH24:MI') AS starts_at,
to_char(upper(b.period), 'DD.MM.YYYY HH24:MI') AS ends_at, b.attendees,
 COALESCE(b.purpose, 'No description') AS purpose
FROM public.booking AS b
JOIN public.room AS r ON r.room_id = b.room_id
JOIN public.office AS o ON o.office_id = r.office_id
JOIN public.member AS m ON m.member_id = b.member_id
WHERE b.status = 'confirmed'
ORDER BY lower(b.period) ASC;
