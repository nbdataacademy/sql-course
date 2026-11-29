-- ============================================================================
-- NB DATA ACADEMY — COMPLETE BEGINNER SQL COURSE (PostgreSQL 16 / pgAdmin 4 · mydatabase)
-- Chapter 14: CROSS JOIN, SELF JOIN & Multi-Table Joins (3+ Tables)
-- Module: #5 Combining Data | Level: Beginner
-- Setup Prerequisite: Run _Database-Setup/00_mydatabase_complete_ddl_dml_205_rows.sql once
-- ============================================================================

-- SQL Scripts Used in Chapter 14

-- Script 1
SELECT e.name AS employee, m.name AS manager
FROM Employees AS e
LEFT JOIN Employees AS m
  ON e.mgr_id = m.emp_id;
