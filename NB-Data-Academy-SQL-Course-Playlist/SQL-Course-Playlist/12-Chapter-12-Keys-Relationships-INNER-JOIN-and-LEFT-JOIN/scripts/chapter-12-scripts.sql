-- ============================================================================
-- NB DATA ACADEMY — COMPLETE BEGINNER SQL COURSE (PostgreSQL 16 / pgAdmin 4 · mydatabase)
-- Chapter 12: Keys, Relationships, INNER JOIN & LEFT JOIN
-- Module: #5 Combining Data | Level: Beginner
-- Setup Prerequisite: Run _Database-Setup/00_mydatabase_complete_ddl_dml_205_rows.sql once
-- ============================================================================

-- SQL Scripts Used in Chapter 12

-- Script 1
SELECT c.id, c.name, o.order_id, o.sales
FROM Customers AS c
LEFT JOIN Orders AS o
  ON c.id = o.cust_id;
