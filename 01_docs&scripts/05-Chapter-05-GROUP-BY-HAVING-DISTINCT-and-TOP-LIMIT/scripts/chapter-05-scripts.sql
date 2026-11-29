-- ============================================================================
-- NB DATA ACADEMY — COMPLETE BEGINNER SQL COURSE (PostgreSQL 16 / pgAdmin 4 · mydatabase)
-- Chapter 05: GROUP BY, HAVING, DISTINCT & TOP / LIMIT
-- Module: #2 Query Data (SELECT) | Level: Beginner
-- Setup Prerequisite: Run _Database-Setup/00_mydatabase_complete_ddl_dml_205_rows.sql once
-- ============================================================================

-- SQL Scripts Used in Chapter 05

-- Script 1
SELECT country, SUM(score) AS total_score
FROM Customers
WHERE score > 0
GROUP BY country
HAVING SUM(score) >= 700
ORDER BY total_score DESC;
