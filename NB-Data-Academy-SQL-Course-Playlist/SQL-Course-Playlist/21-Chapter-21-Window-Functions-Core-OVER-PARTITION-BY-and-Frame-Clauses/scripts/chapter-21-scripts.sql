-- ============================================================================
-- NB DATA ACADEMY — COMPLETE BEGINNER SQL COURSE (PostgreSQL 16 / pgAdmin 4 · mydatabase)
-- Chapter 21: Window Functions Core: OVER(), PARTITION BY & Frame Clauses
-- Module: #7 Aggregations & Window Functions | Level: Intermediate
-- Setup Prerequisite: Run _Database-Setup/00_mydatabase_complete_ddl_dml_205_rows.sql once
-- ============================================================================

-- SQL Scripts Used in Chapter 21

-- Script 1
SELECT order_id, category, sales,
  SUM(sales) OVER (PARTITION BY category) AS cat_total,
  SUM(sales) OVER (
    PARTITION BY category ORDER BY order_date
    ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
  ) AS cat_running_total
FROM Orders;
