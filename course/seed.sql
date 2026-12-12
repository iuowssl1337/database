-- e.eremeev / seed.sql — тестовые данные
\encoding UTF8

INSERT INTO public.office (code, city, address, opened_date) VALUES
('SPB-NEV', 'Saint Petersburg', 'Nevsky Prospekt 48', '2022-03-15'),
('SPB-PET', 'Saint Petersburg', 'Universitetsky Prospekt 28', '2023-09-01'),
('SPB-VAS', 'Saint Petersburg', 'Bolshoy Prospekt VO 54', '2024-01-20'),
('MSK-TVE', 'Moscow', 'Tverskaya Street 12', '2021-06-10'),
('MSK-CIT', 'Moscow', 'Presnenskaya Naberezhnaya 8', '2022-11-05'),
('MSK-BAU', 'Moscow', 'Baumanskaya Street 33', '2024-05-12'),
('KZN-KRE', 'Kazan', 'Kremlevskaya Street 18', '2023-04-01'),
('NSK-LEN', 'Novosibirsk', 'Lenina Street 21', '2024-08-19'),
('EKB-MAL', 'Yekaterinburg', 'Malysheva Street 51', '2025-02-01');

INSERT INTO public.equipment (code, name, category) VALUES
('EQ-4KTV', '65-inch 4K Display', 'av'),
('EQ-PROJ', 'Laser FullHD Projector', 'av'),
('EQ-CONF', 'Polycom Conference Speakerphone', 'av'),
('EQ-CAM', '4K Auto-Tracking Webcam', 'av'),
('EQ-WIFI6', 'Dedicated Wi-Fi 6E Access Point', 'network'),
('EQ-LAN', 'Gigabit Ethernet Dock', 'network'),
('EQ-FLIP', 'Magnetic Glass Flipchart', 'furniture'),
('EQ-ERGO', 'Ergonomic Mesh Chairs Set', 'furniture'),
('EQ-ACOU', 'Acoustic Wall Panels', 'other');

INSERT INTO public.room (office_id, room_code, title, capacity, hourly_rate, has_projector, is_active) VALUES
(1, 'N-101', 'Neva Panorama', 24, 3500.00, true, true),
(1, 'N-102', 'Fontanka Focus', 6, 1200.00, false, true),
(1, 'N-103', 'Admiral Boardroom', 16, 2800.00, true, true),
(2, 'P-201', 'Euler Hall', 40, 4500.00, true, true),
(2, 'P-202', 'Gauss Pod', 4, 800.00, false, true),
(2, 'P-203', 'Markov Lab', 12, 2100.00, true, true),
(3, 'V-301', 'Baltic Lounge', 18, 2600.00, true, true),
(3, 'V-302', 'Rostral Booth', 2, 0.00, false, true),
(4, 'T-101', 'Kremlin View', 30, 5200.00, true, true),
(4, 'T-102', 'Pushkin Study', 8, 1900.00, false, true),
(5, 'C-401', 'Federation Sky', 50, 7500.00, true, true),
(5, 'C-402', 'Mercury Agile', 10, 2400.00, true, true),
(6, 'B-101', 'Bauman Workshop', 20, 2900.00, true, true),
(7, 'K-101', 'Volga Summit', 14, 1800.00, true, true),
(8, 'L-101', 'Akademgorodok Hub', 12, 1600.00, false, true),
(9, 'M-101', 'Ural Granite Renovation', 15, 2000.00, false, false);

INSERT INTO public.room_equipment (room_id, equipment_id, quantity, installed_at) VALUES
(1, 1, 2, '2022-03-15'), (1, 2, 1, '2022-03-15'), (1, 3, 1, '2022-03-15'), (1, 5, 1, '2023-01-10'),
(2, 1, 1, '2022-03-15'), (2, 7, 1, '2022-04-01'),
(3, 2, 1, '2022-03-15'), (3, 3, 1, '2022-03-15'), (3, 4, 1, '2023-05-12'),
(4, 2, 2, '2023-09-01'), (4, 3, 2, '2023-09-01'), (4, 5, 2, '2023-09-01'),
(5, 6, 4, '2023-09-01'),
(6, 1, 1, '2023-09-01'), (6, 2, 1, '2023-09-01'),
(9, 1, 2, '2021-06-10'), (9, 3, 1, '2021-06-10'),
(11, 2, 2, '2022-11-05'), (11, 4, 2, '2022-11-05'), (11, 9, 12, '2022-11-05');

INSERT INTO public.member (full_name, email, phone, membership_tier, registered_at, is_blocked) VALUES
('Evgeny Eremeev', 'e.eremeev@spbu-demo.ru', '+79110000001', 'enterprise', '2025-09-01 10:00:00+03', false),
('Alexey Smirnov', 'a.smirnov@techcorp.ru', '+79110000002', 'pro', '2025-09-12 14:20:00+03', false),
('Maria Petrova', 'm.petrova@designhub.ru', NULL, 'pro', '2025-10-03 11:15:00+03', false),
('Dmitry Volkov', 'd.volkov@startup.io', '+79110000004', 'enterprise', '2025-10-15 09:30:00+03', false),
('Elena Sokolova', 'e.sokolova@finlab.ru', '+79110000005', 'basic', '2025-11-02 16:45:00+03', false),
('Sergey Morozov', 's.morozov@cloudnet.ru', NULL, 'pro', '2025-11-20 12:00:00+03', false),
('Anna Lebedeva', 'a.lebedeva@edu-spb.ru', '+79110000007', 'basic', '2025-12-05 15:10:00+03', false),
('Nikita Kozlov', 'n.kozlov@ailab.ru', '+79110000008', 'enterprise', '2026-01-14 10:30:00+03', false),
('Olga Novikova', 'o.novikova@media.ru', '+79110000009', 'pro', '2026-02-01 13:00:00+03', false),
('Pavel Fedorov', 'p.fedorov@devstudio.ru', NULL, 'basic', '2026-02-18 17:40:00+03', true),
('Tatiana Orlova', 't.orlova@hrgroup.ru', '+79110000011', 'pro', '2026-03-04 09:50:00+03', false),
('Maxim Andreev', 'm.andreev@quant.ru', '+79110000012', 'enterprise', '2026-03-22 11:25:00+03', false),
('Victoria Makarova', 'v.makarova@bio.ru', NULL, 'basic', '2026-04-10 14:00:00+03', false),
('Roman Zaitsev', 'r.zaitsev@logistics.ru', '+79110000014', 'pro', '2026-05-06 16:15:00+03', false),
('Ksenia Solovyova', 'k.solovyova@artspace.ru', '+79110000015', 'basic', '2026-06-19 10:05:00+03', false),
('Igor Pavlov', 'i.pavlov@inactive.ru', NULL, 'basic', '2026-07-01 12:00:00+03', false);

INSERT INTO public.booking (room_id, member_id, period, attendees, status, purpose) VALUES
(1, 1, '[2026-10-05 10:00:00+03, 2026-10-05 12:00:00+03)', 18, 'completed', 'Quarterly architecture review'),
(1, 2, '[2026-10-05 13:00:00+03, 2026-10-05 15:00:00+03)', 12, 'completed', 'Client pitch presentation'),
(1, 4, '[2026-10-06 10:00:00+03, 2026-10-06 13:00:00+03)', 22, 'completed', 'Board strategy sync'),
(1, 1, '[2026-11-26 10:00:00+03, 2026-11-26 12:00:00+03)', 20, 'confirmed', 'Sprint planning'),
(2, 3, '[2026-10-05 11:00:00+03, 2026-10-05 12:30:00+03)', 4, 'completed', 'UX design critique'),
(2, 5, '[2026-10-07 14:00:00+03, 2026-10-07 16:00:00+03)', 5, 'completed', NULL),
(2, 3, '[2026-11-27 15:00:00+03, 2026-11-27 17:00:00+03)', 6, 'confirmed', 'Design system workshop'),
(3, 6, '[2026-10-08 09:00:00+03, 2026-10-08 11:00:00+03)', 14, 'completed', 'DevOps incident postmortem'),
(3, 8, '[2026-10-08 11:00:00+03, 2026-10-08 13:00:00+03)', 10, 'cancelled', 'Cancelled vendor demo'),
(3, 8, '[2026-10-08 11:00:00+03, 2026-10-08 13:00:00+03)', 15, 'completed', 'AI model benchmark review'),
(4, 1, '[2026-10-10 10:00:00+03, 2026-10-10 14:00:00+03)', 35, 'completed', 'University hackathon kickoff'),
(4, 7, '[2026-10-12 16:00:00+03, 2026-10-12 18:00:00+03)', 28, 'completed', 'Database lecture seminar'),
(4, 1, '[2026-11-28 11:00:00+03, 2026-11-28 14:00:00+03)', 38, 'confirmed', 'Coursework defense rehearsal'),
(5, 5, '[2026-10-14 10:00:00+03, 2026-10-14 12:00:00+03)', 3, 'completed', NULL),
(6, 2, '[2026-10-15 13:00:00+03, 2026-10-15 15:00:00+03)', 11, 'completed', 'Backend code review'),
(8, 13, '[2026-10-16 09:00:00+03, 2026-10-16 11:00:00+03)', 2, 'completed', '1-on-1 mentoring'),
(9, 4, '[2026-10-18 10:00:00+03, 2026-10-18 13:00:00+03)', 25, 'completed', 'Investor demo day'),
(9, 12, '[2026-11-29 14:00:00+03, 2026-11-29 17:00:00+03)', 24, 'confirmed', 'Quant research seminar'),
(11, 4, '[2026-10-20 09:00:00+03, 2026-10-20 13:00:00+03)', 45, 'completed', 'Annual partner summit'),
(11, 12, '[2026-10-22 14:00:00+03, 2026-10-22 18:00:00+03)', 40, 'completed', 'FinTech conference'),
(12, 9, '[2026-10-25 11:00:00+03, 2026-10-25 13:00:00+03)', 9, 'completed', 'Editorial board'),
(13, 14, '[2026-11-30 10:00:00+03, 2026-11-30 12:00:00+03)', 16, 'confirmed', NULL);