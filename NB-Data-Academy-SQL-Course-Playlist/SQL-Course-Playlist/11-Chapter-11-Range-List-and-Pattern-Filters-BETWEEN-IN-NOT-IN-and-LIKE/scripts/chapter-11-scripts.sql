-- ============================================================================
-- NB DATA ACADEMY — COMPLETE BEGINNER SQL COURSE (PostgreSQL 16 / pgAdmin 4 · mydatabase)
-- Chapter 11: Range, List & Pattern Filters (BETWEEN, IN, NOT IN & LIKE)
-- Module: #4 Filtering Data | Level: Beginner
-- Setup Prerequisite: Run _Database-Setup/00_mydatabase_complete_ddl_dml_205_rows.sql once
-- ============================================================================

-- SQL Scripts Used in Chapter 11

-- Script 1
SELECT name, country, score
FROM Customers
WHERE score BETWEEN 300 AND 800
  AND country IN ('Germany', 'UK')
  AND name LIKE 'Mar%';
