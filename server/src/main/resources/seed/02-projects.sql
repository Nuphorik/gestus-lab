-- Seed only an empty database. Existing projects and keywords are left untouched.
-- The project IDs match the checked-in files under server/files/<id>.
WITH demo (id, code, name, phase, creation_date, last_update_date, execution_start,
           execution_end, rating, in_cooperation, is_active, type, auditor) AS (
    VALUES
    (26001, 'EVT-26001', 'KL Indie Music Festival', 'Ticket Sales', TIMESTAMP '2026-11-15 09:00:00', TIMESTAMP '2026-12-15 09:00:00', TIMESTAMP '2027-01-18 09:00:00', TIMESTAMP '2027-01-19 18:00:00', 5, true, true, 'Festival', 'Nadia Rahman'),
    (26002, 'EVT-26002', 'Penang Food Carnival', 'Event Preparation', TIMESTAMP '2026-11-14 09:00:00', TIMESTAMP '2026-12-14 09:00:00', TIMESTAMP '2027-01-16 09:00:00', TIMESTAMP '2027-01-19 18:00:00', 4, true, true, 'Festival', 'Farid Iskandar'),
    (26003, 'EVT-26003', 'Malaysia Tech Summit', 'Ticket Sales', TIMESTAMP '2026-11-13 09:00:00', TIMESTAMP '2026-12-13 09:00:00', TIMESTAMP '2027-02-10 09:00:00', TIMESTAMP '2027-02-11 18:00:00', 5, false, true, 'Conference', 'Mei Lin Tan'),
    (26004, 'EVT-26004', 'Johor Anime Convention', 'Planning', TIMESTAMP '2026-11-12 09:00:00', TIMESTAMP '2026-12-12 09:00:00', TIMESTAMP '2027-01-19 09:00:00', TIMESTAMP '2027-01-19 18:00:00', 3, true, true, 'Exhibition', 'Arvind Kumar'),
    (26005, 'EVT-26005', 'Klang Valley Charity Run', 'Registration', TIMESTAMP '2026-11-15 09:00:00', TIMESTAMP '2026-12-15 09:00:00', TIMESTAMP '2027-01-31 09:00:00', TIMESTAMP '2027-02-01 18:00:00', 4, true, true, 'Sports', 'Siti Amina'),
    (26006, 'EVT-26006', 'Cyberjaya Startup Expo', 'Event Preparation', TIMESTAMP '2026-11-10 09:00:00', TIMESTAMP '2026-12-11 09:00:00', TIMESTAMP '2027-01-17 09:00:00', TIMESTAMP '2027-01-19 18:00:00', 4, true, true, 'Exhibition', 'Nadia Rahman'),
    (26007, 'EVT-26007', 'Kota Kinabalu Jazz Night', 'Reconciliation', TIMESTAMP '2026-10-13 09:00:00', TIMESTAMP '2026-12-15 09:00:00', TIMESTAMP '2026-12-12 09:00:00', TIMESTAMP '2026-12-12 18:00:00', 4, false, true, 'Concert', 'Farid Iskandar'),
    (26008, 'EVT-26008', 'Putrajaya Family Fun Day', 'Planning', TIMESTAMP '2026-11-10 09:00:00', TIMESTAMP '2026-12-10 09:00:00', TIMESTAMP '2027-02-20 09:00:00', TIMESTAMP '2027-02-20 18:00:00', 3, true, true, 'Community', 'Mei Lin Tan'),
    (26009, 'EVT-26009', 'Melaka Heritage Festival', 'Completed', TIMESTAMP '2026-09-22 09:00:00', TIMESTAMP '2026-12-10 09:00:00', TIMESTAMP '2026-11-21 09:00:00', TIMESTAMP '2026-11-22 18:00:00', 5, true, false, 'Festival', 'Arvind Kumar'),
    (26010, 'EVT-26010', 'KL Countdown Concert', 'Completed', TIMESTAMP '2025-11-01 09:00:00', TIMESTAMP '2026-01-16 09:00:00', TIMESTAMP '2025-12-31 09:00:00', TIMESTAMP '2026-01-01 18:00:00', 4, false, false, 'Concert', 'Siti Amina'),
    (26011, 'EVT-26011', 'Ipoh Outdoor Music Festival', 'Cancelled', TIMESTAMP '2026-10-06 09:00:00', TIMESTAMP '2026-12-14 09:00:00', TIMESTAMP '2026-12-05 09:00:00', TIMESTAMP '2026-12-06 18:00:00', 2, true, false, 'Festival', 'Nadia Rahman'),
    (26012, 'EVT-26012', 'Penang Digital Commerce Forum', 'Completed', TIMESTAMP '2026-08-15 09:00:00', TIMESTAMP '2026-11-02 09:00:00', TIMESTAMP '2026-10-14 09:00:00', TIMESTAMP '2026-10-15 18:00:00', 5, false, false, 'Conference', 'Farid Iskandar')
), tags (project_id, name) AS (
    VALUES
    (26001, 'live music'),
    (26001, 'ticketing'),
    (26001, 'indoor'),
    (26002, 'food market'),
    (26002, 'community'),
    (26002, 'outdoor'),
    (26003, 'technology'),
    (26003, 'conference'),
    (26003, 'ticketing'),
    (26004, 'anime'),
    (26004, 'exhibition'),
    (26004, 'community'),
    (26005, 'charity'),
    (26005, 'running'),
    (26005, 'registration'),
    (26005, 'outdoor'),
    (26006, 'startup'),
    (26006, 'exhibition'),
    (26006, 'technology'),
    (26007, 'jazz'),
    (26007, 'live music'),
    (26007, 'ticketing'),
    (26008, 'family'),
    (26008, 'community'),
    (26008, 'outdoor'),
    (26009, 'heritage'),
    (26009, 'community'),
    (26009, 'outdoor'),
    (26010, 'concert'),
    (26010, 'live music'),
    (26010, 'ticketing'),
    (26011, 'live music'),
    (26011, 'outdoor'),
    (26011, 'refunds'),
    (26012, 'commerce'),
    (26012, 'conference'),
    (26012, 'technology')
), file_data (project_id, name, type, size, path, parent_path) AS (
    VALUES
    (26001, 'KL Indie - Event Brief.pdf', 'application/pdf', 2519, 'KL Indie - Event Brief.pdf', NULL),
    (26001, 'KL Indie - Operations', 'dir', 0, 'KL Indie - Operations', NULL),
    (26001, 'KL Indie - Allocation.xlsx', 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet', 5921, 'KL Indie - Operations/KL Indie - Allocation.xlsx', 'KL Indie - Operations'),
    (26001, 'KL Indie - Operations Register.csv', 'text/csv', 625, 'KL Indie - Operations/KL Indie - Operations Register.csv', 'KL Indie - Operations'),
    (26002, 'Penang Food - Event Brief.pdf', 'application/pdf', 2474, 'Penang Food - Event Brief.pdf', NULL),
    (26002, 'Penang Food - Operations', 'dir', 0, 'Penang Food - Operations', NULL),
    (26002, 'Penang Food - Allocation.xlsx', 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet', 5830, 'Penang Food - Operations/Penang Food - Allocation.xlsx', 'Penang Food - Operations'),
    (26002, 'Penang Food - Operations Register.csv', 'text/csv', 604, 'Penang Food - Operations/Penang Food - Operations Register.csv', 'Penang Food - Operations'),
    (26003, 'Malaysia Tech - Event Brief.pdf', 'application/pdf', 2494, 'Malaysia Tech - Event Brief.pdf', NULL),
    (26003, 'Malaysia Tech - Operations', 'dir', 0, 'Malaysia Tech - Operations', NULL),
    (26003, 'Malaysia Tech - Allocation.xlsx', 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet', 5933, 'Malaysia Tech - Operations/Malaysia Tech - Allocation.xlsx', 'Malaysia Tech - Operations'),
    (26003, 'Malaysia Tech - Operations Register.csv', 'text/csv', 594, 'Malaysia Tech - Operations/Malaysia Tech - Operations Register.csv', 'Malaysia Tech - Operations'),
    (26004, 'Johor Anime - Event Brief.pdf', 'application/pdf', 2447, 'Johor Anime - Event Brief.pdf', NULL),
    (26004, 'Johor Anime - Operations', 'dir', 0, 'Johor Anime - Operations', NULL),
    (26004, 'Johor Anime - Allocation.xlsx', 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet', 5832, 'Johor Anime - Operations/Johor Anime - Allocation.xlsx', 'Johor Anime - Operations'),
    (26004, 'Johor Anime - Draft Hall Plan.csv', 'text/csv', 169, 'Johor Anime - Operations/Johor Anime - Draft Hall Plan.csv', 'Johor Anime - Operations'),
    (26004, 'Johor Anime - Operations Register.csv', 'text/csv', 584, 'Johor Anime - Operations/Johor Anime - Operations Register.csv', 'Johor Anime - Operations'),
    (26005, 'Klang Valley Run - Event Brief.pdf', 'application/pdf', 2457, 'Klang Valley Run - Event Brief.pdf', NULL),
    (26005, 'Klang Valley Run - Operations', 'dir', 0, 'Klang Valley Run - Operations', NULL),
    (26005, 'Klang Valley Run - Allocation.xlsx', 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet', 5918, 'Klang Valley Run - Operations/Klang Valley Run - Allocation.xlsx', 'Klang Valley Run - Operations'),
    (26005, 'Klang Valley Run - Operations Register.csv', 'text/csv', 584, 'Klang Valley Run - Operations/Klang Valley Run - Operations Register.csv', 'Klang Valley Run - Operations'),
    (26005, 'Klang Valley Run - Wave Plan.csv', 'text/csv', 164, 'Klang Valley Run - Operations/Klang Valley Run - Wave Plan.csv', 'Klang Valley Run - Operations'),
    (26006, 'Cyberjaya Expo - Event Brief.pdf', 'application/pdf', 2459, 'Cyberjaya Expo - Event Brief.pdf', NULL),
    (26006, 'Cyberjaya Expo - Operations', 'dir', 0, 'Cyberjaya Expo - Operations', NULL),
    (26006, 'Cyberjaya Expo - Allocation.xlsx', 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet', 5847, 'Cyberjaya Expo - Operations/Cyberjaya Expo - Allocation.xlsx', 'Cyberjaya Expo - Operations'),
    (26006, 'Cyberjaya Expo - Booth Allocation.csv', 'text/csv', 170, 'Cyberjaya Expo - Operations/Cyberjaya Expo - Booth Allocation.csv', 'Cyberjaya Expo - Operations'),
    (26006, 'Cyberjaya Expo - Operations Register.csv', 'text/csv', 583, 'Cyberjaya Expo - Operations/Cyberjaya Expo - Operations Register.csv', 'Cyberjaya Expo - Operations'),
    (26007, 'KK Jazz - Event Brief.pdf', 'application/pdf', 2459, 'KK Jazz - Event Brief.pdf', NULL),
    (26007, 'KK Jazz - Operations', 'dir', 0, 'KK Jazz - Operations', NULL),
    (26007, 'KK Jazz - Allocation.xlsx', 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet', 5868, 'KK Jazz - Operations/KK Jazz - Allocation.xlsx', 'KK Jazz - Operations'),
    (26007, 'KK Jazz - Operations Register.csv', 'text/csv', 625, 'KK Jazz - Operations/KK Jazz - Operations Register.csv', 'KK Jazz - Operations'),
    (26007, 'KK Jazz - Settlement Review.pdf', 'application/pdf', 2236, 'KK Jazz - Operations/KK Jazz - Settlement Review.pdf', 'KK Jazz - Operations'),
    (26008, 'Putrajaya Family - Event Brief.pdf', 'application/pdf', 2462, 'Putrajaya Family - Event Brief.pdf', NULL),
    (26008, 'Putrajaya Family - Operations', 'dir', 0, 'Putrajaya Family - Operations', NULL),
    (26008, 'Putrajaya Family - Allocation.xlsx', 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet', 5830, 'Putrajaya Family - Operations/Putrajaya Family - Allocation.xlsx', 'Putrajaya Family - Operations'),
    (26008, 'Putrajaya Family - Operations Register.csv', 'text/csv', 589, 'Putrajaya Family - Operations/Putrajaya Family - Operations Register.csv', 'Putrajaya Family - Operations'),
    (26009, 'Melaka Heritage - Event Brief.pdf', 'application/pdf', 2449, 'Melaka Heritage - Event Brief.pdf', NULL),
    (26009, 'Melaka Heritage - Operations', 'dir', 0, 'Melaka Heritage - Operations', NULL),
    (26009, 'Melaka Heritage - Allocation.xlsx', 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet', 5859, 'Melaka Heritage - Operations/Melaka Heritage - Allocation.xlsx', 'Melaka Heritage - Operations'),
    (26009, 'Melaka Heritage - Closeout Report.pdf', 'application/pdf', 2227, 'Melaka Heritage - Operations/Melaka Heritage - Closeout Report.pdf', 'Melaka Heritage - Operations'),
    (26009, 'Melaka Heritage - Entry Summary.csv', 'text/csv', 100, 'Melaka Heritage - Operations/Melaka Heritage - Entry Summary.csv', 'Melaka Heritage - Operations'),
    (26009, 'Melaka Heritage - Operations Register.csv', 'text/csv', 587, 'Melaka Heritage - Operations/Melaka Heritage - Operations Register.csv', 'Melaka Heritage - Operations'),
    (26010, 'KL Countdown - Event Brief.pdf', 'application/pdf', 2434, 'KL Countdown - Event Brief.pdf', NULL),
    (26010, 'KL Countdown - Operations', 'dir', 0, 'KL Countdown - Operations', NULL),
    (26010, 'KL Countdown - Allocation.xlsx', 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet', 5945, 'KL Countdown - Operations/KL Countdown - Allocation.xlsx', 'KL Countdown - Operations'),
    (26010, 'KL Countdown - Closeout Report.pdf', 'application/pdf', 2231, 'KL Countdown - Operations/KL Countdown - Closeout Report.pdf', 'KL Countdown - Operations'),
    (26010, 'KL Countdown - Entry Summary.csv', 'text/csv', 125, 'KL Countdown - Operations/KL Countdown - Entry Summary.csv', 'KL Countdown - Operations'),
    (26010, 'KL Countdown - Operations Register.csv', 'text/csv', 542, 'KL Countdown - Operations/KL Countdown - Operations Register.csv', 'KL Countdown - Operations'),
    (26011, 'Ipoh Outdoor - Event Brief.pdf', 'application/pdf', 2467, 'Ipoh Outdoor - Event Brief.pdf', NULL),
    (26011, 'Ipoh Outdoor - Operations', 'dir', 0, 'Ipoh Outdoor - Operations', NULL),
    (26011, 'Ipoh Outdoor - Allocation.xlsx', 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet', 5936, 'Ipoh Outdoor - Operations/Ipoh Outdoor - Allocation.xlsx', 'Ipoh Outdoor - Operations'),
    (26011, 'Ipoh Outdoor - Cancellation Notice.pdf', 'application/pdf', 2249, 'Ipoh Outdoor - Operations/Ipoh Outdoor - Cancellation Notice.pdf', 'Ipoh Outdoor - Operations'),
    (26011, 'Ipoh Outdoor - Operations Register.csv', 'text/csv', 611, 'Ipoh Outdoor - Operations/Ipoh Outdoor - Operations Register.csv', 'Ipoh Outdoor - Operations'),
    (26011, 'Ipoh Outdoor - Refund Ledger.csv', 'text/csv', 209, 'Ipoh Outdoor - Operations/Ipoh Outdoor - Refund Ledger.csv', 'Ipoh Outdoor - Operations'),
    (26012, 'Penang Commerce - Event Brief.pdf', 'application/pdf', 2442, 'Penang Commerce - Event Brief.pdf', NULL),
    (26012, 'Penang Commerce - Operations', 'dir', 0, 'Penang Commerce - Operations', NULL),
    (26012, 'Penang Commerce - Allocation.xlsx', 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet', 5882, 'Penang Commerce - Operations/Penang Commerce - Allocation.xlsx', 'Penang Commerce - Operations'),
    (26012, 'Penang Commerce - Closeout Report.pdf', 'application/pdf', 2229, 'Penang Commerce - Operations/Penang Commerce - Closeout Report.pdf', 'Penang Commerce - Operations'),
    (26012, 'Penang Commerce - Entry Summary.csv', 'text/csv', 102, 'Penang Commerce - Operations/Penang Commerce - Entry Summary.csv', 'Penang Commerce - Operations'),
    (26012, 'Penang Commerce - Operations Register.csv', 'text/csv', 576, 'Penang Commerce - Operations/Penang Commerce - Operations Register.csv', 'Penang Commerce - Operations')
), added AS (
    INSERT INTO projects (id, code, name, phase, creation_date, last_update_date, execution_start,
                          execution_end, rating, in_cooperation, is_active, type, auditor)
    SELECT * FROM demo
    WHERE NOT EXISTS (SELECT 1 FROM projects)
      AND NOT EXISTS (SELECT 1 FROM keywords)
    RETURNING id, last_update_date
), new_keywords AS (
    INSERT INTO keywords (name)
    SELECT DISTINCT name FROM tags WHERE EXISTS (SELECT 1 FROM added)
    RETURNING id, name
), files_at_depth_0 AS (
    INSERT INTO files (name, type, size, path, date, project_id, parent_id)
    SELECT f.name, f.type, f.size, f.path, a.last_update_date, f.project_id, NULL
    FROM file_data f
    JOIN added a ON a.id = f.project_id
    WHERE f.parent_path IS NULL
    RETURNING id, project_id, path
), files_at_depth_1 AS (
    INSERT INTO files (name, type, size, path, date, project_id, parent_id)
    SELECT f.name, f.type, f.size, f.path, a.last_update_date, f.project_id, parent.id
    FROM file_data f
    JOIN added a ON a.id = f.project_id
    JOIN files_at_depth_0 parent ON parent.project_id = f.project_id AND parent.path = f.parent_path
    WHERE f.parent_path IS NOT NULL
    RETURNING id, project_id, path
), sequence_advanced AS (
    SELECT setval(pg_get_serial_sequence('projects', 'id'),
                  GREATEST(nextval(pg_get_serial_sequence('projects', 'id')), MAX(id))) AS value
    FROM added
    HAVING COUNT(*) > 0
)
INSERT INTO project_keywords (project_id, keyword_id)
SELECT a.id, k.id FROM added a
JOIN tags t ON t.project_id = a.id
JOIN new_keywords k ON k.name = t.name
CROSS JOIN sequence_advanced;
