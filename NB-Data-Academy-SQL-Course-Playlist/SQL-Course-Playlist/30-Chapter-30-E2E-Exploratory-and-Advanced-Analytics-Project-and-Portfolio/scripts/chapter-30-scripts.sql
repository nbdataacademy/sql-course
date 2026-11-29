-- ============================================================================
-- NB DATA ACADEMY — COMPLETE BEGINNER SQL COURSE (PostgreSQL 16 / pgAdmin 4 · mydatabase)
-- Chapter 30: E2E Exploratory & Advanced Analytics Project + Portfolio Capstone
-- Module: #10 End-to-End SQL Projects | Level: Advanced
-- Setup Prerequisite: Run _Database-Setup/00_mydatabase_complete_ddl_dml_205_rows.sql once
-- ============================================================================

-- SQL Scripts Used in Chapter 30

-- Script 1
CREATE VIEW gold.report_customers AS
WITH Base AS (SELECT customer_key, COUNT(order_num) AS orders, SUM(sales_amount) AS spend FROM gold.fact_sales GROUP BY customer_key)
SELECT *, CASE WHEN spend >= 5000 THEN 'VIP' WHEN spend >= 1000 THEN 'Regular' ELSE 'New' END AS segment
FROM Base;
