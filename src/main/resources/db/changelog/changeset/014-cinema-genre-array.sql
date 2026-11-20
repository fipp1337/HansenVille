--liquibase formatted sql

--changeset codex:14
ALTER TABLE cinema_sessions
    ALTER COLUMN genre TYPE VARCHAR(255)[]
    USING genre::VARCHAR(255)[];
