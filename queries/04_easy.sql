SELECT equipment_id, code, name, category
FROM public.equipment
WHERE category IN ('av', 'network')
ORDER BY category ASC, code ASC;