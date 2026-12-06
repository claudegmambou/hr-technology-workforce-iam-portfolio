
# AI-Assisted Workforce Identity Governance & Access Compliance Audit Using SQL

## Project Overview

This project simulates a workforce identity governance and access compliance audit at Northstar Community Bank.

The objective is to identify identity lifecycle control failures, excessive application permissions, and discrepancies between actual employee access and authorized Role-Based Access Control (RBAC) policies.

## Business Objectives

- Identify terminated employees with active application access.
- Detect excessive permissions and privilege creep.
- Reconcile HRIS, IAM, and RBAC policy data.
- Evaluate access governance and least privilege compliance.
- Recommend corrective, detective, and preventive controls.

## Tools and Technologies

- SQLite
- SQL
- AI-assisted prompt engineering
- HRIS data modeling
- Identity and Access Management (IAM)
- Role-Based Access Control (RBAC)
- GitHub

## Database Architecture

| Table | Purpose | Records |
|---|---|---:|
| Employees | HRIS employee information | 8 |
| User_access | Actual application permissions | 15 |
| RBAC_policy | Authorized access policies | 14 |

## Audit Methodology

1. Create and populate the three database tables.
2. Validate database record counts.
3. Use AI-assisted SQL prompt engineering.
4. Reconcile HRIS and IAM data using INNER JOIN.
5. Compare actual permissions against RBAC policies using LEFT JOIN.
6. Validate SQL query results.
7. Assess security risks and recommend remediation.

## Key Audit Findings

| Employee | Finding | Access Exceptions |
|---|---|---:|
| Michael | Offboarding control failure | 2 |
| David | Privilege creep | 1 |
| Jessica | Excessive privileges | 1 |
| **Total** | | **4** |

The audit identified four access exceptions affecting three employees.

## Recommended Security Controls

### Preventive Controls
- Automate HRIS-to-IAM identity lifecycle workflows.
- Validate access requests against approved RBAC policies.
- Enforce least privilege principles.

### Detective Controls
- Conduct recurring identity reconciliation.
- Perform periodic access certification reviews.
- Monitor authentication and application activity logs.

### Corrective Controls
- Investigate and revoke inappropriate permissions.
- Disable terminated employee identities.
- Document and verify remediation activities.

## Responsible Use of AI

AI was used to assist with SQL query generation, technical explanations, troubleshooting, and documentation.

SQL results were executed and validated in SQLite against the simulated dataset.

## Project Documentation

### Professional Audit Report
- [Workforce Identity Governance & Access Compliance Audit (PDF)](Workforce_Identity_Governance_Audit.pdf)

### SQL Scripts
- [01 - Database Setup](SQL/01_database_setup.sql)
- [02 - Database Validation](SQL/02_database_validation.sql)
- [03 - Offboarding Compliance Audit](SQL/03_offboarding_audit.sql)
- [04 - RBAC Compliance Audit](SQL/04_rbac_compliance_audit.sql)

### Audit Evidence
- [Database Validation](Screenshots/01_database_validation.png)
- [Offboarding Audit Results](Screenshots/02_offboarding_audit.png)
- [RBAC Compliance Audit Results](Screenshots/03_rbac_compliance_audit.png)

### AI-Assisted Methodology
- [AI Prompts and Human Validation](AI-Prompts/AI_Assisted_SQL_Prompts.md)


## Skills Demonstrated

- HRIS and IAM data reconciliation
- Workforce identity lifecycle management
- SQL filtering, aggregation, and JOIN operations
- RBAC compliance analysis
- Access governance and risk identification
- AI-assisted business analysis
- Technical and professional documentation

## Disclaimer

Northstar Community Bank is a fictional organization.
All employee records, access permissions, and policies
were created for educational and professional portfolio
purposes. No real employee or banking data was used.

## Author

Claude Gabriella Mambou

Career Focus: HR Technology | Workforce IAM |
Identity Governance | Banking & Financial Services
