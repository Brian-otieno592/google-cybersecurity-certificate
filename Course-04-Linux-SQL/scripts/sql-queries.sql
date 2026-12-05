-- ============================================================
-- SQL Security Query Collection — Course 4
-- Google Cybersecurity Certificate
-- ============================================================
-- Database: MySQL / PostgreSQL compatible unless noted
-- Context:  Security investigation queries for a hypothetical
--           enterprise database with these tables:
--   - employees(id, username, email, department, role, status)
--   - login_attempts(id, username, ip_address, login_time, success)
--   - audit_log(id, username, action, target, timestamp)
--   - access_log(id, username, resource, action, file_size, timestamp)
-- ============================================================

-- ─────────────────────────────────────────────────────────────
-- 1. BASIC SELECT PATTERNS
-- ─────────────────────────────────────────────────────────────

-- All employees
SELECT * FROM employees;

-- Specific columns only
SELECT username, department, role, status FROM employees;

-- Active IT and Security staff
SELECT username, email, role
FROM employees
WHERE status = 'active'
  AND department IN ('IT', 'Security')
ORDER BY role, username;

-- ─────────────────────────────────────────────────────────────
-- 2. FAILED LOGIN INVESTIGATION
-- ─────────────────────────────────────────────────────────────

-- Failed logins in last 24 hours by IP
SELECT
    ip_address,
    COUNT(*) AS attempts,
    MIN(login_time) AS first_attempt,
    MAX(login_time) AS last_attempt
FROM login_attempts
WHERE success = 0
  AND login_time >= NOW() - INTERVAL 24 HOUR
GROUP BY ip_address
ORDER BY attempts DESC
LIMIT 20;

-- Accounts with brute-force activity (> 10 failures in 1 hour)
SELECT
    username,
    ip_address,
    COUNT(*) AS failures
FROM login_attempts
WHERE success = 0
  AND login_time >= NOW() - INTERVAL 1 HOUR
GROUP BY username, ip_address
HAVING failures > 10
ORDER BY failures DESC;

-- Failed then successful (credential stuffing pattern)
SELECT DISTINCT l1.username, l1.ip_address
FROM login_attempts l1
WHERE l1.success = 0
  AND EXISTS (
    SELECT 1 FROM login_attempts l2
    WHERE l2.username = l1.username
      AND l2.ip_address = l1.ip_address
      AND l2.success = 1
      AND l2.login_time > l1.login_time
  );

-- ─────────────────────────────────────────────────────────────
-- 3. ANOMALOUS ACCESS PATTERNS
-- ─────────────────────────────────────────────────────────────

-- After-hours logins (outside 8am–6pm on weekdays)
SELECT username, ip_address, login_time
FROM login_attempts
WHERE success = 1
  AND (
    HOUR(login_time) < 8
    OR HOUR(login_time) > 18
    OR DAYOFWEEK(login_time) IN (1, 7)  -- 1=Sunday, 7=Saturday
  )
ORDER BY login_time DESC;

-- Logins from unusual countries (requires geo-enrichment)
-- (illustrative — assumes country column populated by enrichment)
SELECT username, ip_address, country, login_time
FROM login_attempts
WHERE success = 1
  AND country NOT IN ('KE', 'US', 'GB')  -- expected countries
ORDER BY login_time DESC;

-- Multiple IP addresses for same user in short window (account sharing/takeover)
SELECT
    username,
    COUNT(DISTINCT ip_address) AS unique_ips,
    MIN(login_time) AS first_seen,
    MAX(login_time) AS last_seen
FROM login_attempts
WHERE success = 1
  AND login_time >= NOW() - INTERVAL 24 HOUR
GROUP BY username
HAVING unique_ips > 3
ORDER BY unique_ips DESC;

-- ─────────────────────────────────────────────────────────────
-- 4. PRIVILEGE ESCALATION & ADMIN ACTIVITY
-- ─────────────────────────────────────────────────────────────

-- Privileged account activity audit
SELECT
    a.username,
    e.role,
    a.action,
    a.target,
    a.timestamp
FROM audit_log a
JOIN employees e ON a.username = e.username
WHERE e.role IN ('admin', 'DBA', 'sysadmin', 'superuser')
ORDER BY a.timestamp DESC
LIMIT 50;

-- Sensitive actions (delete, export, privilege changes)
SELECT username, action, target, timestamp
FROM audit_log
WHERE action IN ('DELETE', 'DROP', 'EXPORT', 'GRANT', 'REVOKE', 'TRUNCATE')
ORDER BY timestamp DESC;

-- User with no corresponding employee record (rogue account)
SELECT DISTINCT l.username
FROM login_attempts l
LEFT JOIN employees e ON l.username = e.username
WHERE e.username IS NULL
  AND l.success = 1;

-- ─────────────────────────────────────────────────────────────
-- 5. DATA EXFILTRATION INDICATORS
-- ─────────────────────────────────────────────────────────────

-- Large file access/download events
SELECT username, resource, file_size, action, timestamp
FROM access_log
WHERE action IN ('DOWNLOAD', 'EXPORT', 'COPY')
  AND file_size > 10485760  -- > 10 MB
ORDER BY file_size DESC;

-- Users accessing abnormally high number of files
SELECT
    username,
    COUNT(*) AS file_access_count,
    SUM(file_size) AS total_bytes
FROM access_log
WHERE timestamp >= NOW() - INTERVAL 24 HOUR
  AND action = 'READ'
GROUP BY username
HAVING file_access_count > 500  -- threshold — tune per environment
ORDER BY file_access_count DESC;

-- ─────────────────────────────────────────────────────────────
-- 6. JOIN PATTERNS
-- ─────────────────────────────────────────────────────────────

-- Employees with zero login attempts (dormant accounts — disable)
SELECT e.username, e.department, e.status
FROM employees e
LEFT JOIN login_attempts l ON e.username = l.username
WHERE l.username IS NULL
  AND e.status = 'active';

-- Full picture: employee + login stats
SELECT
    e.username,
    e.department,
    e.role,
    COUNT(l.id) AS total_logins,
    SUM(CASE WHEN l.success = 0 THEN 1 ELSE 0 END) AS failed_logins,
    MAX(l.login_time) AS last_login
FROM employees e
LEFT JOIN login_attempts l ON e.username = l.username
WHERE e.status = 'active'
GROUP BY e.username, e.department, e.role
ORDER BY failed_logins DESC;

-- ─────────────────────────────────────────────────────────────
-- 7. FILTERING PATTERNS QUICK REFERENCE
-- ─────────────────────────────────────────────────────────────

-- LIKE patterns
-- Usernames starting with 'svc_' (service accounts)
SELECT * FROM employees WHERE username LIKE 'svc\_%';

-- Email from specific domain
SELECT * FROM employees WHERE email LIKE '%@contractor.com';

-- BETWEEN for date ranges
SELECT * FROM login_attempts
WHERE login_time BETWEEN '2024-06-01 00:00:00' AND '2024-06-30 23:59:59';

-- IN for list matching
SELECT * FROM audit_log
WHERE action IN ('LOGIN', 'LOGOUT', 'PASSWORD_CHANGE', 'MFA_BYPASS');

-- NOT IN to exclude
SELECT * FROM employees
WHERE department NOT IN ('HR', 'Finance');
