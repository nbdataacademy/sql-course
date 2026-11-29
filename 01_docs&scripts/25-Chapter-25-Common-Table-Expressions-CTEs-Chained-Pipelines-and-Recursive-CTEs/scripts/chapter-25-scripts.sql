-- ============================================================================
-- NB DATA ACADEMY — COMPLETE BEGINNER SQL COURSE (PostgreSQL 16 / pgAdmin 4 · mydatabase)
-- Chapter 25: Common Table Expressions (CTEs), Chained Pipelines & Recursive CTEs
-- Module: #8 Advanced SQL Techniques | Level: Intermediate
-- Setup Prerequisite: Run _Database-Setup/00_mydatabase_complete_ddl_dml_205_rows.sql once
-- ============================================================================

-- SQL Scripts Used in Chapter 25

-- Script 1
WITH CustTotals AS (
  SELECT cust_id, SUM(sales) AS total_sales
  FROM Orders GROUP BY cust_id
), RankedCust AS (
  SELECT *, DENSE_RANK() OVER (ORDER BY total_sales DESC) AS rnk
  FROM CustTotals
)
SELECT * FROM RankedCust WHERE rnk <= 2;
