-- ============================================================================
-- NB DATA ACADEMY — COMPLETE BEGINNER SQL COURSE (PostgreSQL 16 / pgAdmin 4 · mydatabase)
-- Chapter 08: ALTER, DROP, TRUNCATE vs. DELETE: Evolving & Cleaning Tables
-- Module: #3 DDL & DML Mastery | Level: Beginner
-- Setup Prerequisite: Run _Database-Setup/00_mydatabase_complete_ddl_dml_205_rows.sql once
-- ============================================================================

-- SQL Scripts Used in Chapter 08

-- Script 1
ALTER TABLE CustomersClean ADD tier VARCHAR(20);
TRUNCATE TABLE StagingTemp; -- Empties rows, keeps table
DROP TABLE OldBackup;       -- Removes table + data;
