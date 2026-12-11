SELECT room_id, room_code, title, capacity, hourly_rate
FROM public.room
WHERE is_active = true AND capacity >= 15
ORDER BY capacity DESC, room_id ASC;