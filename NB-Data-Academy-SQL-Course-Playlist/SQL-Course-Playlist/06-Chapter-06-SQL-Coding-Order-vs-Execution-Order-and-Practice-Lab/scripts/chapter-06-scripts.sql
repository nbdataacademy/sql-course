-- ============================================================================
-- NB DATA ACADEMY — COMPLETE BEGINNER SQL COURSE (PostgreSQL 16 / pgAdmin 4 · mydatabase)
-- Chapter 06: SQL Coding Order vs. Execution Order + Practice Lab
-- Module: #2 Query Data (SELECT) | Level: Beginner
-- Setup Prerequisite: Run _Database-Setup/00_mydatabase_complete_ddl_dml_205_rows.sql once
-- ============================================================================

-- SQL Scripts Used in Chapter 06

-- Script 1
-- Execution: 1.FROM -> 2.WHERE -> 3.GROUP BY
--            4.HAVING -> 5.SELECT -> 6.ORDER BY -> 7.TOP
SELECT country, SUM(amount) AS rev
FROM Orders
WHERE amount >= 100
GROUP BY country
ORDER BY rev DESC;
