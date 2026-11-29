-- ============================================================================
-- NB DATA ACADEMY — COMPLETE BEGINNER SQL COURSE (PostgreSQL 16 / pgAdmin 4 · mydatabase)
-- Chapter 09: DML Mastery: INSERT, UPDATE, DELETE & Safe Transactions
-- Module: #3 DDL & DML Mastery | Level: Beginner
-- Setup Prerequisite: Run _Database-Setup/00_mydatabase_complete_ddl_dml_205_rows.sql once
-- ============================================================================

-- SQL Scripts Used in Chapter 09

-- Script 1
BEGIN TRANSACTION;
  INSERT INTO Customers VALUES (3, 'Sara', 820);
  UPDATE Customers SET score = 450 WHERE id = 1;
  DELETE FROM Customers WHERE id = 99;
COMMIT; -- Or ROLLBACK if row count looks wrong!;
