
-- Northstar Community Bank (Simulated)
-- Workforce Identity Governance Audit
-- Author: Claude Gabriella Mambou
-- Purpose: Validate database record counts

SELECT 'Employees' AS table_name,
       COUNT(*) AS record_count
FROM Employees

UNION ALL

SELECT 'User_access',
       COUNT(*)
FROM User_access

UNION ALL

SELECT 'RBAC_policy',
       COUNT(*)
FROM RBAC_policy;
