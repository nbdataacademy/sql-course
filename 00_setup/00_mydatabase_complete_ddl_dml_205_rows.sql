-- ============================================================================
-- NB DATA ACADEMY — COMPLETE PRACTICE DATABASE SETUP (DDL + DML)
-- PostgreSQL 16 / pgAdmin 4 · 4 tables · 205 total records
-- Tables: public.customers (50 rows), public.products (35 rows), public.employees (20 rows), public.orders (100 rows)
-- ============================================================================

-- STEP 1: Create Dedicated Practice Database (run once, then connect to mydatabase)
CREATE DATABASE mydatabase;

-- STEP 2: Table Creation Statements (DDL)
-- public.customers: Core retail customer profiles, loyalty scores, and signup dates (50 records)
CREATE TABLE IF NOT EXISTS public.customers (
  customer_id INT PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  country VARCHAR(50) NOT NULL,
  score INT,
  email VARCHAR(120) NOT NULL,
  signup_date DATE NOT NULL
);

-- public.products: Product catalog with categories, brands, unit price, cost, and inventory counts (35 records)
CREATE TABLE IF NOT EXISTS public.products (
  product_id INT PRIMARY KEY,
  product VARCHAR(80) NOT NULL,
  category VARCHAR(40) NOT NULL,
  brand VARCHAR(40) NOT NULL,
  price NUMERIC(10,2) NOT NULL,
  cost NUMERIC(10,2) NOT NULL,
  stock_qty INT NOT NULL
);

-- public.employees: Company staff directory with departments, manager_id hierarchy, and salaries (20 records)
CREATE TABLE IF NOT EXISTS public.employees (
  employee_id INT PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  department VARCHAR(40) NOT NULL,
  role VARCHAR(60) NOT NULL,
  manager_id INT,
  salary NUMERIC(10,2) NOT NULL,
  hire_date DATE NOT NULL
);

-- public.orders: Customer sales transactions linked to customers, products, and employees (100 records)
CREATE TABLE IF NOT EXISTS public.orders (
  order_id INT PRIMARY KEY,
  customer_id INT NOT NULL,
  product_id INT NOT NULL,
  employee_id INT NOT NULL,
  order_date DATE NOT NULL,
  status VARCHAR(25) NOT NULL,
  quantity INT NOT NULL,
  sales NUMERIC(10,2) NOT NULL
);

-- STEP 3: Data Load Statements (DML — All 205 Records)
-- Load 50 records into public.customers
INSERT INTO public.customers (customer_id, first_name, last_name, country, score, email, signup_date) VALUES
  (1, 'Maria', 'Muller', 'Germany', 350, 'maria.muller@retailhub.de', '2024-01-14'),
  (2, 'John', 'Carter', 'USA', 900, 'john.carter@cloudmail.com', '2024-02-03'),
  (3, 'Georg', 'Davies', 'UK', 750, 'georg.davies@britshop.co.uk', '2024-02-19'),
  (4, 'Martin', 'Weber', 'Germany', 500, 'martin.weber@eurodata.de', '2024-03-08'),
  (5, 'Peter', 'Miller', 'USA', 0, 'peter.miller@mailfast.us', '2024-03-21'),
  (6, 'Aarav', 'Sharma', 'UK', 750, 'aarav.sharma@nbacademy-demo.com', '2024-05-17'),
  (7, 'Priya', 'Patel', 'France', 150, 'priya.patel@nbacademy-demo.com', '2024-08-27'),
  (8, 'Liam', 'Anderson', 'Singapore', 100, 'liam.anderson@nbacademy-demo.com', '2024-03-25'),
  (9, 'Sophia', 'Schmidt', 'France', 900, 'sophia.schmidt@nbacademy-demo.com', '2024-02-17'),
  (10, 'Rohan', 'Reddy', 'India', 450, 'rohan.reddy@nbacademy-demo.com', '2025-12-07'),
  (11, 'Emma', 'Wilson', 'Australia', 850, 'emma.wilson@nbacademy-demo.com', '2024-10-11'),
  (12, 'Vikram', 'Nair', 'France', 550, 'vikram.nair@nbacademy-demo.com', '2024-01-15'),
  (13, 'Olivia', 'Taylor', 'Australia', NULL, 'olivia.taylor@nbacademy-demo.com', '2025-07-09'),
  (14, 'Ananya', 'Iyer', 'Germany', 750, 'ananya.iyer@nbacademy-demo.com', '2025-04-16'),
  (15, 'Noah', 'Thomas', 'France', 900, 'noah.thomas@nbacademy-demo.com', '2024-03-02'),
  (16, 'Elena', 'Fischer', 'Canada', 650, 'elena.fischer@nbacademy-demo.com', '2025-03-15'),
  (17, 'Lucas', 'Moreau', 'Singapore', 1000, 'lucas.moreau@nbacademy-demo.com', '2025-02-16'),
  (18, 'Meera', 'Verma', 'Singapore', 400, 'meera.verma@nbacademy-demo.com', '2025-05-20'),
  (19, 'Ethan', 'Moore', 'Canada', 250, 'ethan.moore@nbacademy-demo.com', '2025-07-27'),
  (20, 'Hannah', 'Schneider', 'Singapore', 950, 'hannah.schneider@nbacademy-demo.com', '2025-12-24'),
  (21, 'Karthik', 'Rao', 'Germany', 700, 'karthik.rao@nbacademy-demo.com', '2025-12-02'),
  (22, 'Chloe', 'Martin', 'India', 950, 'chloe.martin@nbacademy-demo.com', '2025-05-07'),
  (23, 'Arjun', 'Kapoor', 'Canada', 900, 'arjun.kapoor@nbacademy-demo.com', '2025-02-27'),
  (24, 'Amelie', 'Laurent', 'Germany', 250, 'amelie.laurent@nbacademy-demo.com', '2024-11-02'),
  (25, 'Daniel', 'Clark', 'Singapore', 250, 'daniel.clark@nbacademy-demo.com', '2025-12-24'),
  (26, 'Neha', 'Gupta', 'UK', NULL, 'neha.gupta@nbacademy-demo.com', '2025-12-04'),
  (27, 'Oliver', 'Wright', 'USA', 250, 'oliver.wright@nbacademy-demo.com', '2024-07-14'),
  (28, 'Claire', 'Dubois', 'UK', 550, 'claire.dubois@nbacademy-demo.com', '2024-12-09'),
  (29, 'Siddharth', 'Menon', 'Canada', 900, 'siddharth.menon@nbacademy-demo.com', '2025-08-04'),
  (30, 'Maya', 'Lewis', 'Germany', 700, 'maya.lewis@nbacademy-demo.com', '2024-07-02'),
  (31, 'Sebastian', 'Hoffmann', 'UK', 600, 'sebastian.hoffmann@nbacademy-demo.com', '2024-09-22'),
  (32, 'Divya', 'Joshi', 'USA', 250, 'divya.joshi@nbacademy-demo.com', '2024-09-22'),
  (33, 'Benjamin', 'Walker', 'Singapore', 350, 'benjamin.walker@nbacademy-demo.com', '2024-08-24'),
  (34, 'Zoe', 'Bernard', 'Canada', 1000, 'zoe.bernard@nbacademy-demo.com', '2024-07-03'),
  (35, 'Nikhil', 'Desai', 'USA', 750, 'nikhil.desai@nbacademy-demo.com', '2024-04-27'),
  (36, 'Isabella', 'Hall', 'USA', 450, 'isabella.hall@nbacademy-demo.com', '2024-12-12'),
  (37, 'Henry', 'Young', 'Canada', 1000, 'henry.young@nbacademy-demo.com', '2024-09-24'),
  (38, 'Kavya', 'Kulkarni', 'France', 200, 'kavya.kulkarni@nbacademy-demo.com', '2024-09-15'),
  (39, 'Alexander', 'King', 'USA', NULL, 'alexander.king@nbacademy-demo.com', '2024-04-10'),
  (40, 'Mia', 'Scott', 'Canada', 900, 'mia.scott@nbacademy-demo.com', '2025-04-09'),
  (41, 'Rahul', 'Bhat', 'Singapore', 750, 'rahul.bhat@nbacademy-demo.com', '2025-10-12'),
  (42, 'Charlotte', 'Green', 'USA', 550, 'charlotte.green@nbacademy-demo.com', '2024-06-06'),
  (43, 'Varun', 'Choudhary', 'UK', 950, 'varun.choudhary@nbacademy-demo.com', '2024-04-02'),
  (44, 'Grace', 'Adams', 'France', 400, 'grace.adams@nbacademy-demo.com', '2024-07-04'),
  (45, 'Mateo', 'Silva', 'USA', 250, 'mateo.silva@nbacademy-demo.com', '2024-10-12'),
  (46, 'Shreya', 'Malhotra', 'India', 800, 'shreya.malhotra@nbacademy-demo.com', '2025-05-05'),
  (47, 'Jack', 'Baker', 'Germany', 950, 'jack.baker@nbacademy-demo.com', '2025-11-03'),
  (48, 'Nadia', 'Kowalski', 'Singapore', 250, 'nadia.kowalski@nbacademy-demo.com', '2024-11-26'),
  (49, 'Aditya', 'Mehta', 'France', 300, 'aditya.mehta@nbacademy-demo.com', '2024-08-05'),
  (50, 'Ava', 'Evans', 'Australia', 300, 'ava.evans@nbacademy-demo.com', '2024-08-21');

-- Load 35 records into public.products
INSERT INTO public.products (product_id, product, category, brand, price, cost, stock_qty) VALUES
  (101, 'Insulated Water Bottle', 'Accessories', 'HydroPeak', 15.00, 7.00, 240),
  (102, 'All-Terrain Bike Tire', 'Accessories', 'TrailGrip', 28.00, 14.00, 145),
  (103, 'Merino Wool Socks', 'Clothing', 'NordicStep', 20.00, 8.00, 310),
  (104, 'Cotton Trucker Cap', 'Clothing', 'UrbanPeak', 25.00, 10.00, 190),
  (105, 'Thermal Riding Gloves', 'Clothing', 'NordicStep', 32.00, 15.00, 165),
  (106, 'USB-C Docking Hub 8-in-1', 'Electronics', 'VoltCore', 68.00, 34.00, 95),
  (107, 'Mechanical Keyboard 75%', 'Electronics', 'KeyCraft', 129.00, 64.00, 72),
  (108, 'Ergonomic Vertical Mouse', 'Electronics', 'KeyCraft', 54.00, 24.00, 130),
  (109, '27-Inch 4K Studio Monitor', 'Electronics', 'OptiView', 389.00, 230.00, 38),
  (110, 'Noise-Cancelling Headset', 'Electronics', 'SonicPulse', 199.00, 98.00, 64),
  (111, '1080p Pro Streaming Webcam', 'Electronics', 'OptiView', 89.00, 42.00, 88),
  (112, 'Portable NVMe SSD 1TB', 'Electronics', 'DataVault', 114.00, 62.00, 112),
  (113, 'Portable NVMe SSD 2TB', 'Electronics', 'DataVault', 195.00, 110.00, 56),
  (114, 'Smart Desk LED Light Bar', 'Office', 'LumiDesk', 46.00, 20.00, 150),
  (115, 'Aluminum Laptop Stand', 'Office', 'LumiDesk', 42.00, 17.00, 210),
  (116, 'Standing Desk Converter', 'Furniture', 'ErgoWorks', 249.00, 135.00, 29),
  (117, 'Mesh Lumbar Office Chair', 'Furniture', 'ErgoWorks', 319.00, 175.00, 24),
  (118, 'Acoustic Felt Desk Mat', 'Office', 'LumiDesk', 29.00, 11.00, 260),
  (119, 'Dual Monitor Gas Arm', 'Office', 'ErgoWorks', 84.00, 39.00, 90),
  (120, 'Wireless Charging Pad', 'Electronics', 'VoltCore', 35.00, 14.00, 185),
  (121, '100W GaN Fast Charger', 'Electronics', 'VoltCore', 59.00, 27.00, 140),
  (122, 'Travel Laptop Backpack 22L', 'Accessories', 'UrbanPeak', 78.00, 36.00, 118),
  (123, 'Waterproof Tech Organizer', 'Accessories', 'UrbanPeak', 27.00, 11.00, 225),
  (124, 'Smart Fitness Band', 'Electronics', 'SonicPulse', 79.00, 38.00, 105),
  (125, 'Bluetooth Studio Speakers', 'Electronics', 'SonicPulse', 149.00, 76.00, 52),
  (126, 'SQL Mastery Reference Book', 'Books', 'NB Press', 44.00, 16.00, 180),
  (127, 'Data Warehousing Blueprint', 'Books', 'NB Press', 49.00, 18.00, 160),
  (128, 'Cloud Analytics Workbook', 'Books', 'NB Press', 39.00, 14.00, 140),
  (129, 'Insulated Coffee Tumbler', 'Accessories', 'HydroPeak', 24.00, 9.00, 275),
  (130, 'Canvas Messenger Tote', 'Accessories', 'UrbanPeak', 48.00, 21.00, 134),
  (131, 'Fleece Zip Pullover', 'Clothing', 'NordicStep', 64.00, 29.00, 96),
  (132, 'Windproof Shell Jacket', 'Clothing', 'TrailGrip', 118.00, 55.00, 62),
  (133, 'Wi-Fi 6E Mesh Router', 'Networking', 'NetWave', 179.00, 94.00, 47),
  (134, 'Managed 8-Port PoE Switch', 'Networking', 'NetWave', 96.00, 48.00, 70),
  (135, 'Cat8 Braided Patch Cable', 'Networking', 'NetWave', 18.00, 6.00, 390);

-- Load 20 records into public.employees
INSERT INTO public.employees (employee_id, first_name, last_name, department, role, manager_id, salary, hire_date) VALUES
  (1, 'Nagendra', 'Lakavathu', 'Executive', 'VP Data Engineering', NULL, 145000.00, '2020-01-15'),
  (2, 'Frank', 'Miller', 'Marketing', 'Marketing Analyst', 6, 55000.00, '2023-04-10'),
  (3, 'Mary', 'Johnson', 'Marketing', 'Growth Lead', 6, 75000.00, '2022-02-18'),
  (4, 'Michael', 'Brown', 'Finance', 'Finance Director', 1, 98000.00, '2021-06-01'),
  (5, 'Carol', 'Davis', 'Sales', 'Account Executive', 8, 64000.00, '2023-08-22'),
  (6, 'Alex', 'Wilson', 'Marketing', 'Head of Marketing', 1, 112000.00, '2021-03-12'),
  (7, 'Divya', 'Nair', 'Engineering', 'Staff Data Engineer', 1, 128000.00, '2021-09-05'),
  (8, 'Marcus', 'Reed', 'Sales', 'Sales Director', 1, 118000.00, '2021-05-19'),
  (9, 'Sneha', 'Kulkarni', 'Engineering', 'Senior ETL Developer', 7, 104000.00, '2022-07-11'),
  (10, 'David', 'Kim', 'Engineering', 'Analytics Engineer', 7, 96000.00, '2022-11-01'),
  (11, 'Elena', 'Rostova', 'Analytics', 'Lead BI Architect', 1, 115000.00, '2021-10-14'),
  (12, 'Rohan', 'Desai', 'Analytics', 'Senior Data Analyst', 11, 88000.00, '2023-01-23'),
  (13, 'Hannah', 'Brooks', 'Analytics', 'BI Developer', 11, 79000.00, '2023-06-15'),
  (14, 'Omar', 'Farooq', 'Engineering', 'Cloud DBA', 7, 108000.00, '2022-04-04'),
  (15, 'Claire', 'Bennett', 'Finance', 'Senior FP&A Analyst', 4, 84000.00, '2022-09-19'),
  (16, 'Arjun', 'Menon', 'Sales', 'Enterprise AE', 8, 92000.00, '2022-12-05'),
  (17, 'Sofia', 'Alvarez', 'Sales', 'Solutions Consultant', 8, 86000.00, '2023-03-13'),
  (18, 'Lucas', 'Weber', 'Engineering', 'Junior Data Engineer', 7, 72000.00, '2024-02-01'),
  (19, 'Meera', 'Iyer', 'Finance', 'Revenue Operations', 4, 78000.00, '2023-10-09'),
  (20, 'Ethan', 'Parker', 'Marketing', 'SEO & Content Strategist', 6, 68000.00, '2024-01-08');

-- Load 100 records into public.orders
INSERT INTO public.orders (order_id, customer_id, product_id, employee_id, order_date, status, quantity, sales) VALUES
  (1001, 1, 101, 5, '2026-01-11', 'Delivered', 2, 30.00),
  (1002, 2, 107, 16, '2026-01-18', 'Delivered', 1, 129.00),
  (1003, 3, 110, 17, '2026-01-24', 'Delivered', 1, 199.00),
  (1004, 4, 106, 5, '2026-02-02', 'Shipped', 2, 136.00),
  (1005, 1, 109, 16, '2026-02-09', 'Delivered', 1, 389.00),
  (1006, 40, 126, 17, '2025-06-18', 'Shipped', 3, 132.00),
  (1007, 35, 107, 8, '2026-06-25', 'Delivered', 3, 387.00),
  (1008, 34, 111, 8, '2025-12-04', 'Delivered', 3, 267.00),
  (1009, 38, 124, 17, '2026-02-05', 'Shipped', 3, 237.00),
  (1010, 46, 110, 8, '2025-07-19', 'Delivered', 3, 597.00),
  (1011, 13, 131, 5, '2026-02-18', 'Delivered', 2, 128.00),
  (1012, 44, 112, 17, '2025-03-12', 'Shipped', 3, 342.00),
  (1013, 46, 115, 2, '2026-10-16', 'Delivered', 1, 42.00),
  (1014, 37, 110, 2, '2025-12-07', 'Processing', 3, 597.00),
  (1015, 14, 119, 8, '2025-07-09', 'Delivered', 2, 168.00),
  (1016, 11, 135, 16, '2026-04-03', 'Processing', 4, 72.00),
  (1017, 48, 109, 17, '2025-10-05', 'Delivered', 4, 1556.00),
  (1018, 18, 123, 16, '2026-01-09', 'Delivered', 4, 108.00),
  (1019, 16, 104, 17, '2026-05-12', 'Shipped', 1, 25.00),
  (1020, 14, 132, 8, '2026-03-21', 'Processing', 4, 472.00),
  (1021, 9, 112, 5, '2026-08-09', 'Processing', 1, 114.00),
  (1022, 40, 103, 17, '2025-01-14', 'Processing', 3, 60.00),
  (1023, 14, 132, 17, '2026-01-11', 'Processing', 3, 354.00),
  (1024, 44, 134, 8, '2025-08-17', 'Delivered', 3, 288.00),
  (1025, 10, 133, 12, '2026-04-03', 'Processing', 2, 358.00),
  (1026, 14, 133, 17, '2025-04-02', 'Processing', 3, 537.00),
  (1027, 22, 118, 8, '2025-10-03', 'Delivered', 4, 116.00),
  (1028, 17, 115, 2, '2025-03-23', 'Cancelled', 4, 168.00),
  (1029, 36, 106, 5, '2026-04-25', 'Cancelled', 2, 136.00),
  (1030, 21, 113, 5, '2026-10-24', 'Delivered', 1, 195.00),
  (1031, 44, 118, 8, '2026-07-21', 'Processing', 3, 87.00),
  (1032, 38, 114, 17, '2025-10-12', 'Delivered', 3, 138.00),
  (1033, 21, 135, 12, '2026-10-18', 'Processing', 3, 54.00),
  (1034, 28, 132, 8, '2025-10-17', 'Cancelled', 4, 472.00),
  (1035, 30, 112, 16, '2026-06-02', 'Delivered', 4, 456.00),
  (1036, 43, 127, 2, '2026-03-23', 'Cancelled', 3, 147.00),
  (1037, 10, 104, 17, '2026-09-25', 'Delivered', 4, 100.00),
  (1038, 24, 105, 17, '2026-08-19', 'Delivered', 4, 128.00),
  (1039, 41, 121, 12, '2025-10-05', 'Delivered', 4, 236.00),
  (1040, 30, 114, 12, '2026-06-06', 'Delivered', 3, 138.00),
  (1041, 34, 118, 3, '2026-09-04', 'Shipped', 3, 87.00),
  (1042, 32, 134, 16, '2025-01-02', 'Delivered', 1, 96.00),
  (1043, 2, 119, 16, '2026-01-13', 'Cancelled', 2, 168.00),
  (1044, 15, 119, 16, '2026-01-07', 'Delivered', 4, 336.00),
  (1045, 18, 125, 17, '2025-04-07', 'Delivered', 2, 298.00),
  (1046, 24, 102, 5, '2025-02-16', 'Cancelled', 1, 28.00),
  (1047, 12, 117, 3, '2025-04-17', 'Delivered', 4, 1276.00),
  (1048, 22, 108, 17, '2025-01-19', 'Shipped', 2, 108.00),
  (1049, 32, 131, 16, '2026-03-03', 'Delivered', 2, 128.00),
  (1050, 3, 103, 2, '2026-03-19', 'Delivered', 4, 80.00),
  (1051, 40, 112, 12, '2026-03-25', 'Processing', 1, 114.00),
  (1052, 36, 133, 2, '2026-10-01', 'Delivered', 3, 537.00),
  (1053, 8, 123, 12, '2026-06-21', 'Cancelled', 4, 108.00),
  (1054, 48, 118, 16, '2026-06-03', 'Delivered', 4, 116.00),
  (1055, 24, 134, 3, '2026-10-27', 'Shipped', 2, 192.00),
  (1056, 21, 103, 5, '2026-10-10', 'Shipped', 3, 60.00),
  (1057, 5, 103, 2, '2026-04-16', 'Delivered', 4, 80.00),
  (1058, 1, 107, 17, '2025-07-11', 'Shipped', 4, 516.00),
  (1059, 47, 111, 12, '2025-10-03', 'Shipped', 2, 178.00),
  (1060, 28, 123, 5, '2025-08-06', 'Cancelled', 2, 54.00),
  (1061, 34, 115, 2, '2026-04-15', 'Delivered', 2, 84.00),
  (1062, 48, 117, 8, '2026-05-27', 'Delivered', 1, 319.00),
  (1063, 3, 105, 2, '2026-08-19', 'Processing', 4, 128.00),
  (1064, 24, 103, 3, '2025-09-16', 'Cancelled', 3, 60.00),
  (1065, 17, 111, 12, '2025-04-06', 'Delivered', 3, 267.00),
  (1066, 28, 109, 3, '2025-06-12', 'Shipped', 2, 778.00),
  (1067, 39, 114, 2, '2026-08-03', 'Processing', 3, 138.00),
  (1068, 33, 103, 12, '2026-06-13', 'Cancelled', 2, 40.00),
  (1069, 26, 107, 8, '2026-07-05', 'Delivered', 4, 516.00),
  (1070, 28, 125, 3, '2026-02-06', 'Delivered', 4, 596.00),
  (1071, 27, 133, 12, '2026-06-04', 'Delivered', 4, 716.00),
  (1072, 36, 113, 2, '2026-03-05', 'Delivered', 3, 585.00),
  (1073, 3, 114, 3, '2026-05-13', 'Delivered', 1, 46.00),
  (1074, 36, 128, 2, '2026-06-25', 'Delivered', 4, 156.00),
  (1075, 9, 105, 12, '2026-10-02', 'Delivered', 2, 64.00),
  (1076, 34, 125, 17, '2026-09-25', 'Shipped', 1, 149.00),
  (1077, 10, 120, 12, '2026-06-21', 'Delivered', 2, 70.00),
  (1078, 23, 104, 16, '2025-09-26', 'Delivered', 4, 100.00),
  (1079, 13, 128, 8, '2025-04-05', 'Delivered', 4, 156.00),
  (1080, 6, 135, 16, '2026-05-27', 'Processing', 3, 54.00),
  (1081, 14, 116, 8, '2025-06-26', 'Delivered', 2, 498.00),
  (1082, 30, 133, 2, '2026-10-22', 'Delivered', 1, 179.00),
  (1083, 17, 120, 17, '2026-10-05', 'Shipped', 4, 140.00),
  (1084, 7, 117, 5, '2026-10-12', 'Cancelled', 1, 319.00),
  (1085, 30, 121, 8, '2026-03-25', 'Shipped', 2, 118.00),
  (1086, 33, 108, 5, '2025-08-23', 'Cancelled', 4, 216.00),
  (1087, 47, 131, 5, '2026-06-20', 'Delivered', 1, 64.00),
  (1088, 46, 113, 5, '2025-06-09', 'Shipped', 4, 780.00),
  (1089, 36, 121, 17, '2025-01-25', 'Delivered', 4, 236.00),
  (1090, 12, 108, 8, '2026-05-15', 'Delivered', 3, 162.00),
  (1091, 20, 105, 12, '2025-07-13', 'Cancelled', 3, 96.00),
  (1092, 16, 116, 8, '2025-05-02', 'Delivered', 1, 249.00),
  (1093, 30, 127, 12, '2025-06-01', 'Delivered', 2, 98.00),
  (1094, 21, 130, 2, '2025-12-24', 'Shipped', 2, 96.00),
  (1095, 6, 102, 17, '2026-02-01', 'Delivered', 1, 28.00),
  (1096, 8, 111, 17, '2026-04-12', 'Delivered', 1, 89.00),
  (1097, 28, 130, 5, '2025-09-21', 'Delivered', 2, 96.00),
  (1098, 45, 114, 3, '2025-02-05', 'Shipped', 3, 138.00),
  (1099, 51, 116, 16, '2026-10-11', 'Shipped', 1, 249.00),
  (1100, 52, 105, 16, '2026-08-16', 'Processing', 4, 128.00);

-- STEP 4: Verify Loaded Record Counts
SELECT 'public.customers' AS table_name, COUNT(*) AS record_count FROM public.customers
UNION ALL
SELECT 'public.products' AS table_name, COUNT(*) AS record_count FROM public.products
UNION ALL
SELECT 'public.employees' AS table_name, COUNT(*) AS record_count FROM public.employees
UNION ALL
SELECT 'public.orders' AS table_name, COUNT(*) AS record_count FROM public.orders;

-- Preview First 10 Customers (Row 1: Maria, Row 2: John)
SELECT customer_id, first_name, last_name, country, score, signup_date
FROM public.customers
ORDER BY customer_id ASC
LIMIT 10;
