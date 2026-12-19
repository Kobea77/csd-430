-- Author: Kobe Alexander
-- Date: December 13, 2026
-- Course: CSD-430
-- Assignment: Library Database Project, Part 4 - Delete Record
-- Purpose: Allow the course JavaBean to read, insert, update, and delete library records.
-- Execute as a MySQL administrator; do not run from JSP.
-- Existing accounts and records are not modified by these grants.

CREATE USER IF NOT EXISTS 'student1'@'127.0.0.1' IDENTIFIED BY 'pass';
CREATE USER IF NOT EXISTS 'student1'@'localhost' IDENTIFIED BY 'pass';
GRANT SELECT, INSERT, UPDATE, DELETE ON CSD430.kobelibrarydata TO 'student1'@'127.0.0.1';
GRANT SELECT, INSERT, UPDATE, DELETE ON CSD430.kobelibrarydata TO 'student1'@'localhost';
SHOW GRANTS FOR 'student1'@'127.0.0.1';
SHOW GRANTS FOR 'student1'@'localhost';
