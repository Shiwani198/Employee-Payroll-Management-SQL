-- ============================================
-- Employee Payroll Management System - Final Clean Result
-- ============================================

-- 1️⃣ Create Database
CREATE DATABASE IF NOT EXISTS EmployeePayrollDB;
USE EmployeePayrollDB;

-- 2️⃣ Drop tables if they exist
DROP TABLE IF EXISTS Attendance;
DROP TABLE IF EXISTS Employee;
DROP TABLE IF EXISTS Department;

-- 3️⃣ Create Tables

CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    salary INT,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
);

CREATE TABLE Attendance (
    emp_id INT PRIMARY KEY,
    working_days INT,
    status VARCHAR(10),
    FOREIGN KEY (emp_id) REFERENCES Employee(emp_id)
);

-- 4️⃣ Insert Data

INSERT INTO Department VALUES
(1, 'HR'),
(2, 'IT'),
(3, 'Finance'),
(4, 'Marketing'),
(5, 'Operations'),
(6, 'Sales');

INSERT INTO Employee VALUES
(101, 'Amit', 50000, 2),
(102, 'Neha', 60000, 1),
(103, 'Rohit', 55000, 2),
(104, 'Pooja', 65000, 3),
(105, 'Ravi', 48000, 1),
(106, 'Sneha', 72000, 2),
(107, 'Karan', 53000, 3),
(108, 'Anjali', 61000, 4),
(109, 'Vikas', 45000, 5),
(110, 'Meena', 58000, 6),
(111, 'Arjun', 67000, 2),
(112, 'Nisha', 49000, 1),
(113, 'Sahil', 54000, 4),
(114, 'Priya', 76000, 3);

INSERT INTO Attendance VALUES
(101, 26, 'Present'),
(102, 28, 'Present'),
(103, 25, 'Absent'),
(104, 27, 'Present'),
(105, 24, 'Absent'),
(106, 29, 'Present'),
(107, 26, 'Present'),
(108, 27, 'Absent'),
(109, 23, 'Present'),
(110, 25, 'Absent'),
(111, 28, 'Present'),
(112, 26, 'Present'),
(113, 24, 'Absent'),
(114, 30, 'Present');

-- 5️⃣ Final Result Query - Shows exactly like your example

SELECT 
    e.emp_id,
    e.emp_name,
    d.dept_name,
    e.salary,
    a.working_days,
    a.status
FROM Employee e
JOIN Department d ON e.dept_id = d.dept_id
JOIN Attendance a ON e.emp_id = a.emp_id
ORDER BY d.dept_name ASC, e.salary DESC;
