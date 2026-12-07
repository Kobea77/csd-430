-- Author: Kobe Alexander
-- Date: November 22, 2026
-- Course: CSD-430
-- Assignment: Database Project - Initial MySQL Database Setup (Library)
-- Purpose: Insert ten sample library book records and display the populated table.
-- Run kobecreateTable.sql first. Run this script only once to avoid duplicates.

USE CSD430;

-- Populate the library with ten books by Brandon Sanderson.
-- Shelf locations and availability are illustrative sample library data.
INSERT INTO kobelibrarydata
    (book_title, author_name, genre, publication_year, shelf_location, is_available)
VALUES
    ('Mistborn: The Final Empire', 'Brandon Sanderson', 'Fantasy', 2006, 'FAN-A01', TRUE),
    ('The Well of Ascension', 'Brandon Sanderson', 'Fantasy', 2007, 'FAN-A02', TRUE),
    ('The Hero of Ages', 'Brandon Sanderson', 'Fantasy', 2008, 'FAN-A03', FALSE),
    ('The Alloy of Law', 'Brandon Sanderson', 'Fantasy', 2011, 'FAN-A04', TRUE),
    ('Shadows of Self', 'Brandon Sanderson', 'Fantasy', 2015, 'FAN-A05', TRUE),
    ('The Bands of Mourning', 'Brandon Sanderson', 'Fantasy', 2016, 'FAN-A06', FALSE),
    ('The Lost Metal', 'Brandon Sanderson', 'Fantasy', 2022, 'FAN-A07', TRUE),
    ('The Way of Kings', 'Brandon Sanderson', 'Epic Fantasy', 2010, 'FAN-B01', TRUE),
    ('Words of Radiance', 'Brandon Sanderson', 'Epic Fantasy', 2014, 'FAN-B02', FALSE),
    ('Oathbringer', 'Brandon Sanderson', 'Epic Fantasy', 2017, 'FAN-B03', TRUE);

-- Show all inserted records for the assignment screenshot.
SELECT book_id, book_title, author_name, genre, publication_year,
       shelf_location, is_available
FROM kobelibrarydata
ORDER BY book_id;

-- Confirm that at least ten records are present.
SELECT COUNT(*) AS total_records FROM kobelibrarydata;
