-- ============================================================================
-- NB DATA ACADEMY — COMPLETE BEGINNER SQL COURSE (PostgreSQL 16 / pgAdmin 4 · mydatabase)
-- Chapter 29: E2E Data Warehouse Project: Bronze, Silver & Gold Star Schema
-- Module: #10 End-to-End SQL Projects | Level: Advanced
-- Setup Prerequisite: Run _Database-Setup/00_mydatabase_complete_ddl_dml_205_rows.sql once
-- ============================================================================

-- SQL Scripts Used in Chapter 29

-- Script 1
CREATE VIEW gold.fact_sales AS
SELECT s.order_num, p.product_key, c.customer_key,
  s.order_date, s.sales_amount, s.quantity
FROM silver.crm_sales_details AS s
LEFT JOIN gold.dim_products AS p ON s.prd_key = p.product_number
LEFT JOIN gold.dim_customers AS c ON s.cust_id = c.customer_id;
