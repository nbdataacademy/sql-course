-- ============================================================================
-- NB DATA ACADEMY — COMPLETE BEGINNER SQL COURSE (PostgreSQL 16 / pgAdmin 4 · mydatabase)
-- Chapter 22: Window Aggregates & Ranking (Running Totals, ROW_NUMBER, RANK, DENSE_RANK)
-- Module: #7 Aggregations & Window Functions | Level: Intermediate
-- Setup Prerequisite: Run _Database-Setup/00_mydatabase_complete_ddl_dml_205_rows.sql once
-- ============================================================================

-- SQL Scripts Used in Chapter 22

-- Script 1
SELECT category, product, sales,
  ROW_NUMBER() OVER (PARTITION BY category ORDER BY sales DESC) AS rn,
  RANK()       OVER (PARTITION BY category ORDER BY sales DESC) AS rnk,
  DENSE_RANK() OVER (PARTITION BY category ORDER BY sales DESC) AS drnk,
  ROUND(100.0 * sales / SUM(sales) OVER (), 1) AS pct_share
FROM ProductSales;
