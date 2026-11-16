--liquibase formatted sql

--changeset fipp1337:8
CREATE TABLE invite_codes (
      id UUID PRIMARY KEY,
      code VARCHAR(100) NOT NULL UNIQUE,
      status VARCHAR(20) NOT NULL DEFAULT 'AVAILABLE',
      email VARCHAR(255)
);