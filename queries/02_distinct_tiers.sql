SELECT member_id, full_name, email, COALESCE(phone, 'not specified') AS phone, membership_tier,
 to_char(registered_at, 'DD.MM.YYYY') AS reg_date
FROM public.member
WHERE is_blocked = false AND membership_tier IN ('pro', 'enterprise')
ORDER BY membership_tier DESC, registered_at ASC;