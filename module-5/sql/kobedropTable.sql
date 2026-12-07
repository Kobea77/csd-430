-- Author: Kobe Alexander
-- Date: November 22, 2026
-- Course: CSD-430
-- Assignment: Database Project - Initial MySQL Database Setup (Library)
-- Purpose: Remove the library table when a database reset is required.
-- WARNING: This permanently deletes the table and all of its records.
-- Do not run before capturing the required assignment screenshots.

USE CSD430;

-- Drop only the assignment table, leaving the database and user intact.
DROP TABLE IF EXISTS kobelibrarydata;
