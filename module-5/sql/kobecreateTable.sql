-- Author: Kobe Alexander
-- Date: November 22, 2026
-- Course: CSD-430
-- Assignment: Database Project - Initial MySQL Database Setup (Library)
-- Purpose: Create the CSD430 database, student1 account, and library data table.
-- Execute using an administrative MySQL account for CREATE USER / GRANT privileges.

-- Create the required course database.
CREATE DATABASE IF NOT EXISTS CSD430
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

-- Create the account specified by the assignment for local MySQL access.
-- If student1 already exists, its password is not modified.
CREATE USER IF NOT EXISTS 'student1'@'localhost' IDENTIFIED BY 'pass';

-- Grant the student account access to the course database for future CRUD assignments.
GRANT SELECT, INSERT, UPDATE, DELETE ON CSD430.* TO 'student1'@'localhost';

-- Select the database before creating its table.
USE CSD430;

-- Keep each book as a separate record with a unique primary key.
CREATE TABLE IF NOT EXISTS kobelibrarydata (
    book_id INT NOT NULL AUTO_INCREMENT,
    book_title VARCHAR(150) NOT NULL,
    author_name VARCHAR(120) NOT NULL,
    genre VARCHAR(50) NOT NULL,
    publication_year SMALLINT UNSIGNED NOT NULL,
    shelf_location VARCHAR(20) NOT NULL,
    is_available BOOLEAN NOT NULL DEFAULT TRUE,
    PRIMARY KEY (book_id)
) ENGINE=InnoDB;

-- Verify that the table was created with the expected columns and primary key.
DESCRIBE kobelibrarydata;
