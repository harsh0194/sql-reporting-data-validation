-- seed.sql
USE cmms_demo;

INSERT INTO users (full_name, email, role, is_active) VALUES
('Ava Patel', 'ava.patel@demo.com', 'manager', TRUE),
('Noah Brown', 'noah.brown@demo.com', 'tech', TRUE),
('Mia Chen', 'mia.chen@demo.com', 'tech', TRUE),
('Liam Singh', 'liam.singh@demo.com', 'requester', TRUE),
('Olivia Martin', 'olivia.martin@demo.com', 'requester', TRUE);

-- Intentionally "bad" record for validation demo (invalid email format)
INSERT INTO users (full_name, email, role, is_active) VALUES
('Test User', 'invalid-email-format', 'requester', TRUE);

INSERT INTO assets (asset_tag, asset_name, location, status, installed_on) VALUES
('HVAC-001', 'Main HVAC Unit', 'Liberty Village', 'active', '2022-05-01'),
('PUMP-014', 'Water Pump #14', 'Plant Floor A', 'maintenance', '2021-09-15'),
('GEN-003', 'Backup Generator', 'Warehouse', 'active', '2020-02-10'),
('CONV-022', 'Conveyor Belt 22', 'Plant Floor B', 'active', '2023-01-20');

INSERT INTO work_orders
(title, description, asset_id, requester_id, assigned_to, status, priority, created_at, due_at, resolved_at)
VALUES
('HVAC temp unstable', 'Temperature swings reported. Check sensors & calibration.', 1, 4, 2, 'in_progress', 'high',
 '2026-01-10 09:15:00', '2026-01-12 17:00:00', NULL),

('Pump vibration alert', 'High vibration threshold exceeded.', 2, 5, 3, 'resolved', 'critical',
 '2026-01-08 14:00:00', '2026-01-09 12:00:00', '2026-01-09 10:30:00'),

('Generator weekly test', 'Run standard weekly load test.', 3, 4, 2, 'closed', 'medium',
 '2026-01-05 08:00:00', '2026-01-06 17:00:00', '2026-01-06 11:00:00'),

('Conveyor belt noise', 'Unusual noise near motor housing.', 4, 5, NULL, 'open', 'high',
 '2026-01-11 13:40:00', '2026-01-13 17:00:00', NULL),

('Broken label printer', 'Printer not feeding labels.', 4, 5, 3, 'open', 'low',
 '2026-01-12 10:20:00', '2026-01-20 17:00:00', NULL);

-- Intentionally "bad" work order for validation demo (resolved before created)
INSERT INTO work_orders
(title, description, asset_id, requester_id, assigned_to, status, priority, created_at, due_at, resolved_at)
VALUES
('Bad timestamp example', 'For validation query demo.', 1, 4, 2, 'resolved', 'low',
 '2026-01-15 10:00:00', '2026-01-16 17:00:00', '2026-01-14 09:00:00');
