SELECT o.code AS office_code, r.room_code, r.title,
 COALESCE(SUM(re.quantity), 0) AS total_equipment_units,
 COALESCE(STRING_AGG(e.name || ' (x' || re.quantity || ')', ', '
ORDER BY e.code), 'No equipment') AS equipment_list
FROM public.room AS r
JOIN public.office AS o ON o.office_id = r.office_id
LEFT JOIN public.room_equipment AS re ON re.room_id = r.room_id
LEFT JOIN public.equipment AS e ON e.equipment_id = re.equipment_id
GROUP BY o.code, r.room_id, r.room_code, r.title
ORDER BY total_equipment_units DESC, r.room_id ASC;