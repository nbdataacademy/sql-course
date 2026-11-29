-- ============================================================================
-- NB DATA ACADEMY — COMPLETE BEGINNER SQL COURSE (PostgreSQL 16 / pgAdmin 4 · mydatabase)
-- Chapter 20: Aggregate Functions: COUNT, SUM, AVG, MIN, MAX & NULL Rules
-- Module: #7 Aggregations & Window Functions | Level: Beginner
-- Setup Prerequisite: Run _Database-Setup/00_mydatabase_complete_ddl_dml_205_rows.sql once
-- ============================================================================

-- SQL Scripts Used in Chapter 20

-- Script 1
SELECT country,
  COUNT(*) AS total_rows,
  COUNT(score) AS scored_rows,
  AVG(COALESCE(score, 0)) AS avg_all
FROM Customers
GROUP BY country;
