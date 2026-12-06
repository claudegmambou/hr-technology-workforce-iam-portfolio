
-- Northstar Community Bank (Simulated)
-- Workforce Identity Governance Audit
-- Author: Claude Gabriella Mambou
-- Purpose: Identify terminated employees
-- with active application access

SELECT
    e.employee_id,
    e.employee_name,
    e.department,
    e.employment_status,
    e.termination_date,
    a.application_name,
    a.access_role,
    a.access_status
FROM Employees e
INNER JOIN User_access a
    ON e.employee_id = a.employee_id
WHERE e.employment_status = 'Terminated'
    AND a.access_status = 'Active';
