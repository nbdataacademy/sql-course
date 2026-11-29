-- ============================================================================
-- NB DATA ACADEMY — COMPLETE BEGINNER SQL COURSE (PostgreSQL 16 / pgAdmin 4 · mydatabase)
-- Chapter 10: Comparison & Logical Operators (AND, OR, NOT & Precedence)
-- Module: #4 Filtering Data | Level: Beginner
-- Setup Prerequisite: Run _Database-Setup/00_mydatabase_complete_ddl_dml_205_rows.sql once
-- ============================================================================

-- SQL Scripts Used in Chapter 10

-- Script 1
SELECT id, country, amount
FROM Orders
WHERE (country = 'USA' OR country = 'UK')
  AND amount >= 100
  AND NOT vip = 1;
