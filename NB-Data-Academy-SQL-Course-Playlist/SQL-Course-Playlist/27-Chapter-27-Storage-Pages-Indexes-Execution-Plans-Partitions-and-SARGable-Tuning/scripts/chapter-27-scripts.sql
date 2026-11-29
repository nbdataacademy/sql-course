-- ============================================================================
-- NB DATA ACADEMY — COMPLETE BEGINNER SQL COURSE (PostgreSQL 16 / pgAdmin 4 · mydatabase)
-- Chapter 27: Storage Pages, Indexes, Execution Plans, Partitions & SARGable Tuning
-- Module: #9 Performance & AI With SQL | Level: Advanced
-- Setup Prerequisite: Run _Database-Setup/00_mydatabase_complete_ddl_dml_205_rows.sql once
-- ============================================================================

-- SQL Scripts Used in Chapter 27

-- Script 1
CREATE NONCLUSTERED INDEX IX_Orders_Date
ON Orders (order_date)
INCLUDE (cust_id, sales); -- Eliminates Key Lookup!
SELECT cust_id, sales FROM Orders
WHERE order_date >= '2025-01-01' AND order_date < '2026-01-01';
