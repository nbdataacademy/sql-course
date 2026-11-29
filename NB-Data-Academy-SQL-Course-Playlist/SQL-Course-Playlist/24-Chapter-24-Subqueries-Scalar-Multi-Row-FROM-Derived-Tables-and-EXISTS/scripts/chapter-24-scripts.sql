-- ============================================================================
-- NB DATA ACADEMY — COMPLETE BEGINNER SQL COURSE (PostgreSQL 16 / pgAdmin 4 · mydatabase)
-- Chapter 24: Subqueries: Scalar, Multi-Row, FROM Derived Tables & EXISTS
-- Module: #8 Advanced SQL Techniques | Level: Intermediate
-- Setup Prerequisite: Run _Database-Setup/00_mydatabase_complete_ddl_dml_205_rows.sql once
-- ============================================================================

-- SQL Scripts Used in Chapter 24

-- Script 1
SELECT name, score
FROM Customers AS c
WHERE score > (SELECT AVG(score) FROM Customers)
  AND EXISTS (
    SELECT 1 FROM Orders AS o WHERE o.cust_id = c.id
  );
