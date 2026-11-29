-- ============================================================================
-- NB DATA ACADEMY — COMPLETE BEGINNER SQL COURSE (PostgreSQL 16 / pgAdmin 4 · mydatabase)
-- Chapter 15: SET Operators (UNION, UNION ALL, EXCEPT, INTERSECT) & Join Lab
-- Module: #5 Combining Data | Level: Beginner
-- Setup Prerequisite: Run _Database-Setup/00_mydatabase_complete_ddl_dml_205_rows.sql once
-- ============================================================================

-- SQL Scripts Used in Chapter 15

-- Script 1
SELECT order_id, cust_name FROM Orders_2024
UNION ALL
SELECT order_id, cust_name FROM Orders_2025;
-- EXCEPT returns rows in 2024 missing from 2025;
