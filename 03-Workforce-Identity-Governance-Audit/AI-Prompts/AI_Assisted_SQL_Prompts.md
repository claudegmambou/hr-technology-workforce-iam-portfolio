
# AI-Assisted SQL Audit Methodology

## Project Context

Organization: Northstar Community Bank (Simulated)

Project: Workforce Identity Governance and Access
Compliance Audit

Objective: Use AI-assisted SQL development to identify
workforce identity lifecycle failures and unauthorized
application permissions.

## Prompt 01 - Database Validation

### Business Requirement

Verify the expected number of records in each database
table before conducting the audit.

### Reconstructed AI Prompt

Generate a SQLite query using COUNT and UNION ALL
to display the total number of records in the
Employees, User_access, and RBAC_policy tables.

### Validation Results

- Employees: 8 records
- User_access: 15 records
- RBAC_policy: 14 records

## Prompt 02 - Offboarding Compliance Audit

### Business Requirement

Identify terminated employees who retain active
application permissions.

### Reconstructed AI Prompt

Generate a SQL query that joins the Employees and
User_access tables using employee_id.

Return employees whose employment_status is
Terminated and whose access_status is Active.

Include employee information, termination date,
application name, access role, and access status.

### Validation Results

Two active application permissions were identified
for one terminated employee.

## Prompt 03 - RBAC Compliance Audit

### Business Requirement

Identify active employees whose active application
permissions do not match authorized RBAC policies.

### Reconstructed AI Prompt

Generate a SQL query using INNER JOIN and LEFT JOIN
across Employees, User_access, and RBAC_policy.

Compare department, job title, application name,
and access role against the authorized RBAC policy.

Return only active employees with active permissions
that have no matching authorized policy.

Exclude terminated employees and employees on leave.

### Validation Results

- One privilege creep exception
- One excessive privilege exception

## Human Validation and Oversight

AI-generated SQL must not be accepted without
independent review and validation.

The following activities were performed during
this project:

- Reviewing SQL query logic.
- Understanding JOIN conditions.
- Executing SQL queries in SQLite.
- Comparing actual and expected results.
- Interpreting findings from a business perspective.
- Identifying potential security risks.
- Recommending appropriate security controls.

## Responsible AI Usage

AI was used as a supporting tool, not as an
independent decision-maker.

No confidential employee information, production
credentials, or real banking data was submitted
to AI tools.

All datasets used in this project were simulated.

## Key Competencies Demonstrated

- AI-assisted SQL development
- Business requirement formulation
- Prompt engineering
- Critical thinking
- SQL result validation
- Human oversight
- Responsible AI usage
- Identity governance analysis

## Conclusion

AI can improve the efficiency of workforce identity
governance audits when combined with human expertise,
technical validation, and appropriate security controls.
