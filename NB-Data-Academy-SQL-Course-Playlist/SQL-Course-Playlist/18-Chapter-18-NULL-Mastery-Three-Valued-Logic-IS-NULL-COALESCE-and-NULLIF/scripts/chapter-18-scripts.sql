-- ============================================================================
-- NB DATA ACADEMY — COMPLETE BEGINNER SQL COURSE (PostgreSQL 16 / pgAdmin 4 · mydatabase)
-- Chapter 18: NULL Mastery: Three-Valued Logic, IS NULL, COALESCE & NULLIF
-- Module: #6 Row-Level Functions | Level: Beginner
-- Setup Prerequisite: Run _Database-Setup/00_mydatabase_complete_ddl_dml_205_rows.sql once
-- ============================================================================

-- SQL Scripts Used in Chapter 18

-- Script 1
SELECT rep_id,
  COALESCE(bonus, 0) AS safe_bonus,
  revenue / NULLIF(calls, 0) AS rev_per_call
FROM SalesReps
WHERE bonus IS NULL OR bonus >= 0;
