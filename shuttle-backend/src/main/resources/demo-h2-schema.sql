-- ============================================
-- H2 Demo Database Schema Adjustments
-- ============================================

-- PostgreSQL normally generates this timestamp.
-- Add the equivalent default to the H2 alert table.

ALTER TABLE alert
    ALTER COLUMN created_at
        SET DEFAULT CURRENT_TIMESTAMP;
