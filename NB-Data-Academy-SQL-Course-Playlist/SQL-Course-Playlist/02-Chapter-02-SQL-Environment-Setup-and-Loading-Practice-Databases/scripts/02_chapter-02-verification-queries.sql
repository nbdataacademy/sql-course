-- ============================================================================
-- NB DATA ACADEMY — COMPLETE BEGINNER SQL COURSE
-- Chapter 02: SQL Environment Setup & Loading Practice Databases — Verification Queries
-- ============================================================================

-- Query 1
-- Chapter 2: Verify NB Data Academy Practice Database (mydatabase)
-- Tables loaded: customers (50), orders (100), products (35), employees (20)
SELECT COUNT(*) AS total_customers FROM public.customers;
SELECT customer_id, first_name, last_name, country, score, signup_date
FROM public.customers
ORDER BY customer_id ASC
LIMIT 10;

-- Query 2
-- Verify exact table record counts in mydatabase
SELECT 'public.customers' AS table_name, COUNT(*) AS rows FROM public.customers
UNION ALL
SELECT 'public.orders', COUNT(*) FROM public.orders
UNION ALL
SELECT 'public.products', COUNT(*) FROM public.products
UNION ALL
SELECT 'public.employees', COUNT(*) FROM public.employees;
