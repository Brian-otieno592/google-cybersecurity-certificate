# Course 4 — SQL: Complete Notes

---

## 1. What Is SQL?

**Structured Query Language (SQL)** is the standard language for interacting with
relational databases. Security analysts use SQL to:
- Query access logs and event tables
- Investigate failed logins, privilege changes, data access patterns
- Correlate data across multiple tables
- Extract evidence for incident investigations

---

## 2. Database Concepts

**Relational Database** — data stored in tables (relations) with rows and columns.
Relationships enforced via primary keys (PK) and foreign keys (FK).

| Concept | Definition |
|---------|-----------|
| Table | A set of rows and columns (like a spreadsheet) |
| Row / Record | A single data entry |
| Column / Field | A data attribute |
| Primary Key (PK) | Uniquely identifies each row; cannot be NULL |
| Foreign Key (FK) | References a PK in another table — creates the relationship |
| Index | Data structure to speed up queries on a column |
| View | Saved query that behaves like a virtual table |
| Schema | The structure definition of tables, columns, data types |

**Common Databases:** MySQL, PostgreSQL, SQLite, Microsoft SQL Server, Oracle DB

---

## 3. SELECT — The Core Query

```sql
-- Select all columns
SELECT * FROM employees;

-- Select specific columns
SELECT username, department, last_login FROM employees;

-- Alias columns
SELECT username AS user, department AS dept FROM employees;

-- Select distinct values only
SELECT DISTINCT department FROM employees;

-- Limit results
SELECT * FROM login_attempts LIMIT 10;

-- Count rows
SELECT COUNT(*) FROM login_attempts;
SELECT COUNT(*) AS total_attempts FROM login_attempts;
```

---

## 4. WHERE — Filtering

```sql
-- Exact match
SELECT * FROM employees WHERE department = 'IT';

-- Numeric comparison
SELECT * FROM login_attempts WHERE attempts > 5;

-- Not equal
SELECT * FROM employees WHERE status != 'active';

-- Multiple conditions (AND)
SELECT * FROM login_attempts
WHERE success = 0 AND ip_address = '192.168.1.100';

-- Multiple conditions (OR)
SELECT * FROM employees
WHERE department = 'IT' OR department = 'Security';

-- NOT operator
SELECT * FROM employees WHERE NOT department = 'IT';

-- NULL checks
SELECT * FROM employees WHERE last_login IS NULL;
SELECT * FROM employees WHERE last_login IS NOT NULL;

-- Range: BETWEEN (inclusive on both ends)
SELECT * FROM login_attempts
WHERE login_time BETWEEN '2024-01-01' AND '2024-01-31';

-- IN: match any value in a list
SELECT * FROM employees
WHERE department IN ('IT', 'Security', 'DevOps');

-- LIKE: pattern matching
-- % = any sequence of characters
-- _ = exactly one character
SELECT * FROM employees WHERE username LIKE 'admin%';     -- starts with admin
SELECT * FROM employees WHERE email LIKE '%@company.com'; -- ends with domain
SELECT * FROM employees WHERE username LIKE 'b_ian';      -- b + 1 char + ian
```

---

## 5. ORDER BY and GROUP BY

```sql
-- Sort results
SELECT * FROM login_attempts ORDER BY login_time DESC;    -- newest first
SELECT * FROM employees ORDER BY department ASC, username ASC;  -- multi-column

-- Group and aggregate
SELECT department, COUNT(*) AS headcount
FROM employees
GROUP BY department;

SELECT department, COUNT(*) AS headcount
FROM employees
GROUP BY department
HAVING COUNT(*) > 10;    -- HAVING filters groups (WHERE filters rows)

-- Full aggregation example
SELECT
    ip_address,
    COUNT(*) AS total_attempts,
    SUM(CASE WHEN success = 0 THEN 1 ELSE 0 END) AS failed,
    MAX(login_time) AS last_attempt
FROM login_attempts
GROUP BY ip_address
ORDER BY failed DESC
LIMIT 20;
```

---

## 6. Aggregate Functions

```sql
COUNT(*)           -- count all rows
COUNT(column)      -- count non-NULL values
SUM(column)        -- sum of values
AVG(column)        -- arithmetic mean
MIN(column)        -- minimum value
MAX(column)        -- maximum value
```

---

## 7. JOINs

Combine data from multiple tables.

```sql
-- INNER JOIN: only rows with matches in BOTH tables
SELECT e.username, l.login_time, l.success
FROM employees e
INNER JOIN login_attempts l ON e.employee_id = l.employee_id;

-- LEFT JOIN: all rows from left table + matching from right (NULL if no match)
SELECT e.username, l.login_time
FROM employees e
LEFT JOIN login_attempts l ON e.employee_id = l.employee_id;
-- Useful: find employees who have NEVER logged in (l.login_time IS NULL)

-- RIGHT JOIN: opposite of LEFT JOIN (less common)

-- FULL OUTER JOIN: all rows from both tables
-- Not supported in all databases (MySQL uses UNION instead)

-- Practical security query: employees + their failed logins
SELECT
    e.username,
    e.department,
    COUNT(l.id) AS failed_attempts
FROM employees e
LEFT JOIN login_attempts l
    ON e.employee_id = l.employee_id
    AND l.success = 0
GROUP BY e.employee_id, e.username, e.department
HAVING COUNT(l.id) > 3
ORDER BY failed_attempts DESC;
```

---

## 8. Security Investigation Queries

```sql
-- Failed logins in the last 24 hours
SELECT ip_address, username, COUNT(*) AS attempts
FROM login_attempts
WHERE success = 0
  AND login_time >= NOW() - INTERVAL 24 HOUR
GROUP BY ip_address, username
ORDER BY attempts DESC;

-- Accounts locked out (> 10 failures)
SELECT username, COUNT(*) AS failures
FROM login_attempts
WHERE success = 0
  AND login_time >= NOW() - INTERVAL 1 HOUR
GROUP BY username
HAVING failures > 10;

-- After-hours access (outside 8AM-6PM)
SELECT username, login_time, ip_address
FROM login_attempts
WHERE success = 1
  AND (HOUR(login_time) < 8 OR HOUR(login_time) > 18);

-- External IP logins (not RFC 1918 private)
SELECT username, ip_address, login_time
FROM login_attempts
WHERE ip_address NOT LIKE '192.168.%'
  AND ip_address NOT LIKE '10.%'
  AND ip_address NOT LIKE '172.16.%'
  AND success = 1;

-- Privileged account activity
SELECT a.username, a.action, a.target, a.timestamp
FROM audit_log a
JOIN employees e ON a.username = e.username
WHERE e.role IN ('admin', 'DBA', 'sysadmin')
ORDER BY a.timestamp DESC;

-- Data accessed by a specific user (potential exfiltration)
SELECT resource, action, timestamp
FROM access_log
WHERE username = 'suspicious.user'
  AND action IN ('READ', 'DOWNLOAD', 'EXPORT')
ORDER BY timestamp;
```

---

## 9. DDL (Data Definition Language)

```sql
-- Create a table
CREATE TABLE login_attempts (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL,
    ip_address VARCHAR(45),
    login_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    success TINYINT(1) DEFAULT 0,
    user_agent TEXT
);

-- Modify a table
ALTER TABLE login_attempts ADD COLUMN country VARCHAR(3);
ALTER TABLE login_attempts DROP COLUMN user_agent;

-- Drop a table (irreversible)
DROP TABLE temp_data;
```

---

## 10. Database Security Basics

### Principle of Least Privilege in SQL
```sql
-- Create a read-only analyst user
CREATE USER 'analyst'@'localhost' IDENTIFIED BY 'SecurePass123!';
GRANT SELECT ON security_db.* TO 'analyst'@'localhost';
FLUSH PRIVILEGES;

-- Do NOT grant: INSERT, UPDATE, DELETE, DROP, CREATE, ALL PRIVILEGES
```

### SQL Injection — What Analysts Should Know
**Vulnerable code (pseudo-SQL):**
```sql
-- User input: ' OR '1'='1
SELECT * FROM users WHERE username = '' OR '1'='1' AND password = 'anything';
-- This returns ALL users — authentication bypassed
```

**Defences:**
- Parameterised queries / prepared statements
- Input validation and sanitisation
- Stored procedures
- WAF (Web Application Firewall)
- Least privilege (read-only accounts where possible)

### Evidence Preservation
- Never run UPDATE or DELETE on evidence databases
- Create a read-only copy or snapshot before analysis
- Document every query you run with timestamps
- Chain of custody — log analyst access
