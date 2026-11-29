-- ============================================================================
-- NB DATA ACADEMY — COMPLETE BEGINNER SQL COURSE (PostgreSQL 16 / pgAdmin 4 · mydatabase)
-- Chapter 26: Views, CTAS, Temp Tables, Stored Procedures & Triggers
-- Module: #8 Advanced SQL Techniques | Level: Intermediate
-- Setup Prerequisite: Run _Database-Setup/00_mydatabase_complete_ddl_dml_205_rows.sql once
-- ============================================================================

-- SQL Scripts Used in Chapter 26

-- Script 1
CREATE VIEW gold.vw_ActiveCustomers AS
SELECT id, name, score FROM Customers WHERE score > 0;
CREATE PROCEDURE sp_LoadByCountry @Country VARCHAR(40) AS
BEGIN TRY SELECT * FROM Customers WHERE country = @Country; END TRY
BEGIN CATCH THROW; END CATCH;
