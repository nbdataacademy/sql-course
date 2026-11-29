-- ============================================================================
-- NB DATA ACADEMY — COMPLETE BEGINNER SQL COURSE (PostgreSQL 16 / pgAdmin 4 · mydatabase)
-- Chapter 01: What Is SQL, Databases & Career Paths (From Absolute Zero)
-- Module: #1 Introduction | Level: Beginner
-- Setup Prerequisite: Run _Database-Setup/00_mydatabase_complete_ddl_dml_205_rows.sql once
-- ============================================================================

-- SQL Scripts Used in Chapter 01

-- Script 1
CREATE TABLE Demo (id INT PRIMARY KEY); -- DDL Structure
INSERT INTO Demo VALUES (1);            -- DML Rows
SELECT name, score FROM Customers       -- DQL Read
WHERE score > 500;                      -- TCL: COMMIT/ROLLBACK;
