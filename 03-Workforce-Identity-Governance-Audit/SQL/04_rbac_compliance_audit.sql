
-- Northstar Community Bank (Simulated)
-- Workforce Identity Governance Audit
-- Author: Claude Gabriella Mambou
-- Purpose: Identify active employees with
-- active permissions that violate RBAC policies

SELECT
    e.employee_id,
    e.employee_name,
    e.department,
    e.job_title,
    a.application_name,
    a.access_role,
    a.access_status
FROM Employees e

INNER JOIN User_access a
    ON e.employee_id = a.employee_id

LEFT JOIN RBAC_policy p
    ON e.department = p.department
    AND e.job_title = p.job_title
    AND a.application_name = p.application_name
    AND a.access_role = p.authorized_role

WHERE e.employment_status = 'Active'
    AND a.access_status = 'Active'
    AND p.policy_id IS NULL;
