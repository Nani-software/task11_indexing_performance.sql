-- Task 11: Indexing and Query Performance Optimization
-- Database: MySQL

-- 1. Create Database
CREATE DATABASE IF NOT EXISTS company_db;
USE company_db;

-- 2. Create Table
CREATE TABLE employees (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100),
    department VARCHAR(50),
    salary INT
);

-- 3. Insert Sample Data
INSERT INTO employees (name, email, department, salary) VALUES
('Navaneeth', 'navaneeth@gmail.com', 'IT', 45000),
('Ravi', 'ravi@gmail.com', 'HR', 30000),
('Suresh', 'suresh@gmail.com', 'IT', 50000),
('Anil', 'anil@gmail.com', 'Finance', 40000),
('Kiran', 'kiran@gmail.com', 'IT', 48000);

-- =====================================================
-- 4. Query WITHOUT Index (Slow Query)
-- =====================================================
EXPLAIN
SELECT * FROM employees
WHERE email = 'navaneeth@gmail.com';

-- Expected:
-- type = ALL (Full Table Scan)

-- =====================================================
-- 5. Create Index on Frequently Searched Column
-- =====================================================
CREATE INDEX idx_email ON employees(email);

-- =====================================================
-- 6. Query WITH Index (Optimized Query)
-- =====================================================
EXPLAIN
SELECT * FROM employees
WHERE email = 'navaneeth@gmail.com';

-- Expected:
-- type = ref
-- key = idx_email
-- rows = 1

-- =====================================================
-- 7. Example Where Index May Hurt Performance
-- =====================================================
-- Index on low-cardinality column
CREATE INDEX idx_department ON employees(department);

-- Query (may not give big performance gain)
EXPLAIN
SELECT * FROM employees
WHERE department = 'IT';

-- =====================================================
-- 8. Show Indexes
-- =====================================================
SHOW INDEX FROM employees;
