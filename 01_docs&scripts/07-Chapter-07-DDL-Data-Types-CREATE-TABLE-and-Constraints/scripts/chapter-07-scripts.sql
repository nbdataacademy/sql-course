-- ============================================================================
-- NB DATA ACADEMY — COMPLETE BEGINNER SQL COURSE (PostgreSQL 16 / pgAdmin 4 · mydatabase)
-- Chapter 07: DDL Data Types, CREATE TABLE & Constraints
-- Module: #3 DDL & DML Mastery | Level: Beginner
-- Setup Prerequisite: Run _Database-Setup/00_mydatabase_complete_ddl_dml_205_rows.sql once
-- ============================================================================

-- SQL Scripts Used in Chapter 07

-- Script 1
CREATE TABLE CustomersClean (
  cust_id INT PRIMARY KEY,
  email   VARCHAR(120) UNIQUE NOT NULL,
  score   INT DEFAULT 0 CHECK (score >= 0),
  joined  DATE NOT NULL
);
