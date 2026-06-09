-- WebBank database schema
-- The PHP backend creates these tables automatically via CREATE TABLE IF NOT EXISTS,
-- but this file documents the full schema and can be used for a fresh init:
--   sqlite3 database/main.db < database/schema.sql

CREATE TABLE IF NOT EXISTS users (
    card       TEXT,
    firstname  TEXT,
    lastname   TEXT,
    id         TEXT,
    password   TEXT,
    ref        TEXT,
    funds      NUMBER,
    UNIQUE (card)
);

CREATE TABLE IF NOT EXISTS sessions (
    linked   TEXT,
    start    TEXT,
    sessionA TEXT,
    sessionB TEXT
);

CREATE TABLE IF NOT EXISTS transactions (
    party1  TEXT,
    party2  TEXT,
    ammount TEXT,
    stamp   TEXT
);

CREATE TABLE IF NOT EXISTS buisnesses (
    name TEXT,
    id   TEXT
);

-- Payment codes used for QR-based payment requests
CREATE TABLE IF NOT EXISTS paycodes (
    name        TEXT,
    discription TEXT,
    creator     TEXT,
    ammount     TEXT,
    limited     TEXT,
    uses        TEXT,
    ref         TEXT
);

CREATE TABLE IF NOT EXISTS savings (
    account    TEXT,
    ammount    TEXT,
    intrest    TEXT,
    minimumAge TEXT
);
