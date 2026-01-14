-- Create the database
CREATE DATABASE IF NOT EXISTS library_db;
USE library_db;

-- Create authors table first (books table references it)
CREATE TABLE `library_db`.`authors` (
  `Author_ID` INT NOT NULL,
  `Name` VARCHAR(100) NOT NULL,
  `Country` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`Author_ID`));

-- Create books table with foreign key constraint
CREATE TABLE `library_db`.`book` (
  `Book_ID` INT NOT NULL,
  `Title` VARCHAR(200) NOT NULL,
  `Genre` VARCHAR(50) NULL,
  `Published_Year` INT NULL,
  `Author_ID` INT NULL,
  FOREIGN KEY (Author_ID) REFERENCES authors(Author_ID),
  PRIMARY KEY (`Book_ID`));

-- Insert data into authors table
INSERT INTO `library_db`.`authors` 
(`Author_ID`, `Name`, `Country`) 
VALUES ('101', 'Thandiwe Mkhize', 'South Africa');
INSERT INTO `library_db`.`authors` 
(`Author_ID`, `Name`, `Country`) 
VALUES ('102', 'Johan van der Merwe', 'Netherlands');
INSERT INTO `library_db`.`authors` 
(`Author_ID`, `Name`, `Country`) 
VALUES ('103', 'Sipho Dlamini', 'South Africa');
INSERT INTO `library_db`.`authors` 
(`Author_ID`, `Name`, `Country`) 
VALUES ('104', 'Zanele Molefe', 'Zimbabwe');

-- Insert data into books table
INSERT INTO `library_db`.`book` 
(`Book_ID`, `Title`, `Genre`, `Published_Year`, `Author_ID`) 
VALUES ('1', 'The Journey of Knowledge', 'non-fiction', '2018', '101');
INSERT INTO `library_db`.`book` 
(`Book_ID`, `Title`, `Genre`, `Published_Year`, `Author_ID`) 
VALUES ('2', 'Adventures in Coding', 'Technology', '2021', '102');
INSERT INTO `library_db`.`book` 
(`Book_ID`, `Title`, `Genre`, `Published_Year`, `Author_ID`) 
VALUES ('3', 'The Art of Storytelling', 'Fiction', '2015', '103');
INSERT INTO `library_db`.`book` 
(`Book_ID`, `Title`, `Genre`, `Published_Year`, `Author_ID`) 
VALUES ('4', 'Learning SQL for Beginners', 'Technology', '2020', '102');
INSERT INTO `library_db`.`book` 
(`Book_ID`, `Title`, `Genre`, `Published_Year`, `Author_ID`) 
VALUES ('5', 'Hidden Gems of South African Tales', 'Fiction', '2017', '104');

-- 1. Retrieve all books sorted by Published_Year in descending order
SELECT * FROM book
ORDER BY Published_Year DESC;

-- 2. Retrieve all authors sorted alphabetically by Name
SELECT * FROM authors
ORDER BY Name;

-- 1. Display the first 3 books using LIMIT
SELECT * FROM book
LIMIT 3;

-- 2. Display the next 2 books (skip the first 3) using OFFSET
SELECT * FROM books
LIMIT 2 OFFSET 3;

-- 1. Find all books with the word "Coding" in the title
SELECT * FROM book
WHERE Title LIKE '%Coding%';

-- 2. Find all authors whose names start with "S"
SELECT * FROM authors
WHERE Name LIKE 'S%';

-- 1. INNER JOIN to display each book along with its author’s name and country
SELECT 
    book.Book_ID,
    book.Title,
    book.Genre,
    book.Published_Year,
    authors.Name AS Author_Name,
    authors.Country AS Author_Country
FROM book
INNER JOIN authors 
ON book.Author_ID = authors.Author_ID;

-- 2. Count how many books each author has written
SELECT 
    authors.Author_ID,
    authors.Name,
    COUNT(book.Book_ID) AS Books_Written
FROM authors
LEFT JOIN books
ON authors.Author_ID = book.Author_ID
GROUP BY authors.Author_ID, authors.Name
ORDER BY Books_Written DESC;

-- 1. Find all books published before 2018, written by authors from South Africa
SELECT 
    book.*,
    authors.Name,
    authors.Country
FROM book
INNER JOIN authors
ON book.Author_ID = authors.Author_ID
WHERE book.Published_Year < 2018
  AND authors.Country = 'South Africa';

-- 2. Add a new column ISBN to the books table
ALTER TABLE `library_db`.`book` 
ADD COLUMN `ISBN` VARCHAR(20) NULL AFTER `Author_ID`;

-- Update ISBN numbers for each book (assuming fictional ISBNs for demonstration)
UPDATE `library_db`.`book` SET `ISBN` = '978-0-123456-78-9' WHERE (`Book_ID` = '1');
UPDATE `library_db`.`book` SET `ISBN` = '978-0-987654-32-1' WHERE (`Book_ID` = '2');
UPDATE `library_db`.`book` SET `ISBN` = '978-0-555555-55-5' WHERE (`Book_ID` = '3');
UPDATE `library_db`.`book` SET `ISBN` = '978-0-111111-11-1' WHERE (`Book_ID` = '4');
UPDATE `library_db`.`book` SET `ISBN` = '978-0-999999-99-9' WHERE (`Book_ID` = '5');

-- Verify ISBN column was added and populated
SELECT * FROM book;
