-- =============================================================================
-- Script: setup_schema.sql
-- Purpose: Creates the AOC_USER and grants directory privileges for file I/O.
-- Note: Must be executed by a user with DBA privileges (e.g., SYS or SYSTEM).
-- =============================================================================

-- 1. Create the user (Adjust password as needed)
CREATE USER aoc_user IDENTIFIED BY "Aoc_Password_2025!";

-- 2. Grant basic connection and development privileges
GRANT CONNECT, RESOURCE TO aoc_user;
GRANT UNLIMITED TABLESPACE TO aoc_user;

-- 3. Create the Directory Object
-- IMPORTANT: Change '/path/to/your/advent-of-code-plsql' to the actual absolute
-- path on your database server (or local machine if running DB locally).
CREATE OR REPLACE DIRECTORY AOC_DIR AS '/path/to/your/advent-of-code-plsql';

-- 4. Grant read/write access to the AOC_USER
GRANT READ, WRITE ON DIRECTORY AOC_DIR TO aoc_user;

PROMPT "Setup complete. Please connect as AOC_USER to compile packages."
