
-- Northstar Community Bank (Simulated)
-- Workforce Identity Governance Audit
-- Author: Claude Gabriella Mambou
-- Purpose: Create and populate the audit database
-- Run in a new SQLite database.

PRAGMA foreign_keys = ON;

-- 1. Create HRIS Employees table

CREATE TABLE Employees (
    employee_id TEXT PRIMARY KEY,
    employee_name TEXT NOT NULL,
    department TEXT,
    job_title TEXT,
    manager TEXT,
    employment_status TEXT,
    hire_date TEXT,
    termination_date TEXT
);

-- 2. Populate Employees table

INSERT INTO Employees VALUES
('001', 'Sarah', 'Customer Service', 'CSR', 'Robert', 'Active', '2026-12-01', NULL),
('002', 'David', 'Finance', 'Financial Analyst', 'Linda', 'Active', '2024-03-15', NULL),
('003', 'Michael', 'IT', 'IT Specialist', 'Thomas', 'Terminated', '2023-06-10', '2026-11-25'),
('004', 'Jessica', 'HR', 'HR Specialist', 'Mary', 'Active', '2025-02-12', NULL),
('005', 'James', 'IT', 'IT Support', 'Thomas', 'Active', '2024-08-20', NULL),
('006', 'Emily', 'Finance', 'Accountant', 'Linda', 'Leave', '2023-09-05', NULL),
('007', 'Daniel', 'Finance', 'Financial Analyst', 'Linda', 'Active', '2025-01-15', NULL),
('008', 'Rachel', 'HR', 'HR Assistant', 'Mary', 'Active', '2026-04-10', NULL);

-- 3. Create IAM User_access table

CREATE TABLE User_access (
    access_id INTEGER PRIMARY KEY,
    employee_id TEXT NOT NULL,
    application_name TEXT NOT NULL,
    access_role TEXT,
    access_status TEXT,
    FOREIGN KEY (employee_id)
        REFERENCES Employees(employee_id)
);

-- 4. Populate User_access table

INSERT INTO User_access VALUES
(1, '001', 'CRM', 'Standard User', 'Active'),
(2, '001', 'Microsoft 365', 'Standard User', 'Active'),
(3, '002', 'Finance System', 'Financial Analyst', 'Active'),
(4, '002', 'HRIS', 'HR Administrator', 'Active'),
(5, '002', 'Microsoft 365', 'Standard User', 'Active'),
(6, '003', 'Core Banking', 'IT Support', 'Active'),
(7, '003', 'Microsoft 365', 'Standard User', 'Active'),
(8, '003', 'Help Desk', 'IT Support', 'Revoked'),
(9, '004', 'HRIS', 'HR Specialist', 'Active'),
(10, '004', 'Loan System', 'Loan Approver', 'Active'),
(11, '005', 'Help Desk', 'IT Support', 'Active'),
(12, '006', 'Finance System', 'Accountant', 'Suspended'),
(13, '007', 'Finance System', 'Financial Analyst', 'Active'),
(14, '008', 'HRIS', 'HR Assistant', 'Active'),
(15, '008', 'Microsoft 365', 'Standard User', 'Active');

-- 5. Create RBAC policy table

CREATE TABLE RBAC_policy (
    policy_id INTEGER PRIMARY KEY,
    department TEXT NOT NULL,
    job_title TEXT NOT NULL,
    application_name TEXT NOT NULL,
    authorized_role TEXT NOT NULL
);

-- 6. Populate RBAC policy table

INSERT INTO RBAC_policy VALUES
(1, 'Customer Service', 'CSR', 'CRM', 'Standard User'),
(2, 'Customer Service', 'CSR', 'Microsoft 365', 'Standard User'),
(3, 'Finance', 'Financial Analyst', 'Finance System', 'Financial Analyst'),
(4, 'Finance', 'Financial Analyst', 'Microsoft 365', 'Standard User'),
(5, 'IT', 'IT Specialist', 'Help Desk', 'IT Support'),
(6, 'IT', 'IT Specialist', 'Microsoft 365', 'Standard User'),
(7, 'HR', 'HR Specialist', 'HRIS', 'HR Specialist'),
(8, 'HR', 'HR Specialist', 'Microsoft 365', 'Standard User'),
(9, 'IT', 'IT Support', 'Help Desk', 'IT Support'),
(10, 'IT', 'IT Support', 'Microsoft 365', 'Standard User'),
(11, 'Finance', 'Accountant', 'Finance System', 'Accountant'),
(12, 'Finance', 'Accountant', 'Microsoft 365', 'Standard User'),
(13, 'HR', 'HR Assistant', 'HRIS', 'HR Assistant'),
(14, 'HR', 'HR Assistant', 'Microsoft 365', 'Standard User');
