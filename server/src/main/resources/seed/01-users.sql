-- InitialDataLoader creates the administrator before this script runs.
-- Reuse its BCrypt hash without embedding the workshop password.
INSERT INTO users (email, first_name, last_name, role, password)
SELECT demo.email, demo.first_name, 'Demo', demo.role, admin.password
FROM users admin
CROSS JOIN (VALUES
    ('modifier@example.test', 'Asha', 'MODIFIER'),
    ('reader@example.test', 'Daniel', 'READER')
) AS demo(email, first_name, role)
WHERE admin.email = 'admin@example.test' AND admin.role = 'ADMIN'
  AND NOT EXISTS (SELECT 1 FROM users u WHERE u.email = demo.email);
