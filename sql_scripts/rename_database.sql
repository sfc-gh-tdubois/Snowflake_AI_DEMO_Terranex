-- ========================================================================
-- Rename SF_AI_DEMO database to zzz_expired_SF_AI_DEMO
-- This script renames the existing database using accountadmin role
-- ========================================================================

-- Switch to accountadmin role to have necessary privileges for database operations
USE ROLE accountadmin;

-- Rename the database from SF_AI_DEMO to zzz_expired_SF_AI_DEMO
ALTER DATABASE SF_AI_DEMO RENAME TO zzz_expired_SF_AI_DEMO;

-- Verify the rename operation was successful
SHOW DATABASES LIKE 'zzz_expired_SF_AI_DEMO';

-- Optional: Show all databases to confirm the change
SHOW DATABASES;
