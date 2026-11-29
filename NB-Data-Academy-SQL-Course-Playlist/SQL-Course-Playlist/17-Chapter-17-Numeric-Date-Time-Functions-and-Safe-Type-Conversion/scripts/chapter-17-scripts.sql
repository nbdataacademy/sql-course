-- ============================================================================
-- NB DATA ACADEMY — COMPLETE BEGINNER SQL COURSE (PostgreSQL 16 / pgAdmin 4 · mydatabase)
-- Chapter 17: Numeric, Date/Time Functions & Safe Type Conversion
-- Module: #6 Row-Level Functions | Level: Beginner
-- Setup Prerequisite: Run _Database-Setup/00_mydatabase_complete_ddl_dml_205_rows.sql once
-- ============================================================================

-- SQL Scripts Used in Chapter 17

-- Script 1
SELECT order_id,
  ROUND(price, 2) AS net_price,
  DATEDIFF(day, order_date, ship_date) AS ship_days,
  DATEADD(day, 30, order_date) AS return_deadline
FROM Orders;
