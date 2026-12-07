-- Author: Kobe Alexander
-- Date: November 22, 2026
-- Course: CSD-430
-- Assignment: Module 5, Part 2 - JavaBean MySQL Record Lookup
-- Purpose: Grant the course database user permission to read library records from Java
-- IMPORTANT: Run as MySQL administrator, NOT inside a JavaBean or JSP.
-- Password specified by the course; use stronger credentials outside the classroom.

CREATE USER IF NOT EXISTS 'student1'@'localhost' IDENTIFIED BY 'pass';
-- Match the JDBC TCP loopback address used by the application.
CREATE USER IF NOT EXISTS 'student1'@'127.0.0.1' IDENTIFIED BY 'pass';

-- Existing accounts retain their password; adjust it manually if it differs.
-- SELECT is sufficient for this week's read-only JavaBean.
GRANT SELECT ON CSD430.kobelibrarydata TO 'student1'@'localhost';
GRANT SELECT ON CSD430.kobelibrarydata TO 'student1'@'127.0.0.1';

SHOW GRANTS FOR 'student1'@'localhost';
SHOW GRANTS FOR 'student1'@'127.0.0.1';
