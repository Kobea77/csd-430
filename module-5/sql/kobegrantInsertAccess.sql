-- Author: Kobe Alexander
-- Date: November 28, 2026
-- Course: CSD-430
-- Assignment: Module 6 - Library Create Record (Project Part 2)
-- Purpose: Grant INSERT and SELECT rights to the Java application user outside the JavaBean.
-- Run as an administrator; do not run from the web application.
CREATE USER IF NOT EXISTS 'student1'@'localhost' IDENTIFIED BY 'pass';
CREATE USER IF NOT EXISTS 'student1'@'127.0.0.1' IDENTIFIED BY 'pass';
GRANT SELECT, INSERT ON CSD430.kobelibrarydata TO 'student1'@'localhost';
GRANT SELECT, INSERT ON CSD430.kobelibrarydata TO 'student1'@'127.0.0.1';
SHOW GRANTS FOR 'student1'@'localhost';
SHOW GRANTS FOR 'student1'@'127.0.0.1';
