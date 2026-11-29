-- ============================================================================
-- NB DATA ACADEMY — COMPLETE BEGINNER SQL COURSE (PostgreSQL 16 / pgAdmin 4 · mydatabase)
-- Chapter 16: String Functions: CONCAT, UPPER, LOWER, TRIM, SUBSTRING & REPLACE
-- Module: #6 Row-Level Functions | Level: Beginner
-- Setup Prerequisite: Run _Database-Setup/00_mydatabase_complete_ddl_dml_205_rows.sql once
-- ============================================================================

-- SQL Scripts Used in Chapter 16

-- Script 1
SELECT id,
  UPPER(TRIM(REPLACE(raw_name, '-', ' '))) AS clean_name,
  LEFT(sku, 4) AS dept,
  SUBSTRING(sku, 6, 3) AS item_num
FROM Contacts;
