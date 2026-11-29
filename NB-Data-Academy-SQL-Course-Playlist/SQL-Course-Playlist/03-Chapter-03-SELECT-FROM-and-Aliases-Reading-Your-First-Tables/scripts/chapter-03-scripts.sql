-- ============================================================================
-- NB DATA ACADEMY — COMPLETE BEGINNER SQL COURSE (PostgreSQL 16 / pgAdmin 4 · mydatabase)
-- Chapter 03: SELECT, FROM & Aliases: Reading Your First Tables
-- Module: #2 Query Data (SELECT) | Level: Beginner
-- Setup Prerequisite: Run _Database-Setup/00_mydatabase_complete_ddl_dml_205_rows.sql once
-- ============================================================================

-- SQL Scripts Used in Chapter 03

-- Script 1
SELECT
  c.first_name AS customer_name,
  c.country,
  c.score AS loyalty_points
FROM sales.Customers AS c;
