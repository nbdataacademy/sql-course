-- ============================================================================
-- NB DATA ACADEMY — COMPLETE BEGINNER SQL COURSE (PostgreSQL 16 / pgAdmin 4 · mydatabase)
-- Chapter 19: CASE WHEN Statements: Conditional Columns, Buckets & Flags
-- Module: #6 Row-Level Functions | Level: Beginner
-- Setup Prerequisite: Run _Database-Setup/00_mydatabase_complete_ddl_dml_205_rows.sql once
-- ============================================================================

-- SQL Scripts Used in Chapter 19

-- Script 1
SELECT order_id, amount,
  CASE
    WHEN amount >= 500 THEN 'High'
    WHEN amount >= 100 THEN 'Medium'
    ELSE 'Low'
  END AS order_tier
FROM Orders;
