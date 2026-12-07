--liquibase formatted sql

--changeset fipp1337:13
INSERT INTO invite_codes (id, code, status, email)
SELECT
    gen_random_uuid(),
    'HANSEN-WELCOME-' || (2025 + i),
    'AVAILABLE',
    NULL
FROM generate_series(1, 50) AS i
    ON CONFLICT (code) DO NOTHING;