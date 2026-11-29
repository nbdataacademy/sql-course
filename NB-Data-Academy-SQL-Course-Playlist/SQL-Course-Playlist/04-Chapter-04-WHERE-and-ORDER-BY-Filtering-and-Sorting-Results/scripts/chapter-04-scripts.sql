-- ============================================================================
-- NB DATA ACADEMY — COMPLETE BEGINNER SQL COURSE (PostgreSQL 16 / pgAdmin 4 · mydatabase)
-- Chapter 04: WHERE & ORDER BY: Filtering and Sorting Results
-- Module: #2 Query Data (SELECT) | Level: Beginner
-- Setup Prerequisite: Run _Database-Setup/00_mydatabase_complete_ddl_dml_205_rows.sql once
-- ============================================================================

-- SQL Scripts Used in Chapter 04

-- Script 1
SELECT name, country, score
FROM Customers
WHERE score >= 500
ORDER BY score DESC, name ASC;
