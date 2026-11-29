-- ============================================================================
-- NB DATA ACADEMY — COMPLETE BEGINNER SQL COURSE (PostgreSQL 16 / pgAdmin 4 · mydatabase)
-- Chapter 13: RIGHT JOIN, FULL OUTER JOIN & Anti Joins
-- Module: #5 Combining Data | Level: Beginner
-- Setup Prerequisite: Run _Database-Setup/00_mydatabase_complete_ddl_dml_205_rows.sql once
-- ============================================================================

-- SQL Scripts Used in Chapter 13

-- Script 1
-- Find customers with ZERO orders (Left Anti Join):
SELECT c.id, c.name
FROM Customers AS c
LEFT JOIN Orders AS o ON c.id = o.cust_id
WHERE o.cust_id IS NULL;
