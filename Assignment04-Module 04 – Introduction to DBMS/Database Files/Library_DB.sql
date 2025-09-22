-- EXTRA LAB PRACTISE FOR DATABASE CONCEPTS

-- Create a database called library_db and a table books with columns: book_id,title, author, publisher, year_of_publication, and price. Insert five records into the table.


CREATE DATABASE library_db;

USE library_db;

CREATE TABLE books (
    book_id INT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    author VARCHAR(100) NOT NULL,
    publisher VARCHAR(100),
    year_of_publication YEAR,
    price DECIMAL(10,2)
);

INSERT INTO books (book_id, title, author, publisher, year_of_publication, price) VALUES
(1, 'The Alchemist', 'Paulo Coelho', 'HarperOne', 1988, 299.50),
(2, 'To Kill a Mockingbird', 'Harper Lee', 'J.B. Lippincott & Co.', 1960, 399.00),
(3, '1984', 'George Orwell', 'Secker & Warburg', 1949, 450.00),
(4, 'Pride and Prejudice', 'Jane Austen', 'T. Egerton', 1955, 350.00),
(5, 'The Great Gatsby', 'F. Scott Fitzgerald', 'Charles Scribner\'s Sons', 1925, 280.00);


SELECT * FROM books;



-- Create a table members in library_db with columns: member_id, member_name, date_of_membership, and email. Insert five records into this table.

CREATE TABLE members (
    member_id INT PRIMARY KEY,
    member_name VARCHAR(100) NOT NULL,
    date_of_membership DATE,
    email VARCHAR(100) UNIQUE
);


INSERT INTO members (member_id, member_name, date_of_membership, email) VALUES
(1, 'Aman Tomar', '2025-01-15', 'aman.tomar@example.com'),
(2, 'Riya Sharma', '2025-02-10', 'riya.sharma@example.com'),
(3, 'Vikram Singh', '2025-03-05', 'vikram.singh@example.com'),
(4, 'Anjali Mehta', '2025-04-12', 'anjali.mehta@example.com'),
(5, 'Rahul Verma', '2025-05-20', 'rahul.verma@example.com');

SELECT * FROM members;

-- Retrieve all members who joined the library before 2022. Use appropriate SQL syntax with WHERE and ORDER BY.

SELECT *
FROM members
WHERE date_of_membership < '2022-01-01'
ORDER BY date_of_membership;


-- Write SQL queries to display the titles of books published by a specific author. Sort the results by year_of_publication in descending order.

SELECT title
FROM books
WHERE author = 'George Orwell'
ORDER BY year_of_publication DESC;

-- Add a CHECK constraint to ensure that the price of books in the books table is greater than 0.

ALTER TABLE books
ADD CONSTRAINT chk_price_positive
CHECK (price > 0);

-- Modify the members table to add a UNIQUE constraint on the email column, ensuring that each member has a unique email address.

ALTER TABLE members
ADD CONSTRAINT unique_email
UNIQUE (email);

-- Create a table authors with the following columns: author_id, first_name, last_name, and country. Set author_id as the primary key.

CREATE TABLE authors (
    author_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    country VARCHAR(50)
);

-- Lab 4: Create a table publishers with columns: publisher_id, publisher_name, contact_number, and address. Set publisher_id as the primary key and contact_number as unique.

CREATE TABLE publishers (
    publisher_id INT PRIMARY KEY,
    publisher_name VARCHAR(100) NOT NULL,
    contact_number VARCHAR(15) UNIQUE,
    address VARCHAR(200)
);

-- Add a new column genre to the books table. Update the genre for all existing records.

-- Step 1: Add the new column
ALTER TABLE books
ADD COLUMN genre VARCHAR(50);

-- Step 2: Update the genre for existing records
UPDATE books
SET genre = CASE 
    WHEN title = 'The Alchemist' THEN 'Fiction'
    WHEN title = 'To Kill a Mockingbird' THEN 'Classic'
    WHEN title = '1984' THEN 'Dystopian'
    WHEN title = 'Pride and Prejudice' THEN 'Romance'
    WHEN title = 'The Great Gatsby' THEN 'Classic'
END;


-- Modify the members table to increase the length of the email column to 100 characters.

ALTER TABLE members
MODIFY COLUMN email VARCHAR(100);

-- Drop the publishers table from the database after verifying its structure.

DESCRIBE publishers;
SHOW CREATE TABLE publishers;

DROP TABLE publishers;

-- Create a backup of the members table and then drop the original members table

CREATE TABLE members_backup AS
SELECT * FROM members;

SELECT * FROM members_backup;

DROP TABLE members;

-- Insert three new authors into the authors table, then update the last name of one of the authors.

-- Step 1: Insert 3 new authors
INSERT INTO authors (author_id, first_name, last_name, country) VALUES
(1, 'George', 'Orwell', 'United Kingdom'),
(2, 'Jane', 'Austen', 'United Kingdom'),
(3, 'Paulo', 'Coelho', 'Brazil');

-- Step 2: Update the last name of one author
-- Example: Change 'Coelho' to 'Coelho-Silva'
UPDATE authors
SET last_name = 'Coelho-Silva'
WHERE first_name = 'Paulo' AND last_name = 'Coelho';


-- Delete a book from the books table where the price is higher than $100.

DELETE FROM books
WHERE price > 100;

-- Update the year_of_publication of a book with a specific book_id.

-- Example: Update the year of the book with book_id = 3
UPDATE books
SET year_of_publication = 1950
WHERE book_id = 3;


-- Increase the price of all books published before 2015 by 10%.

UPDATE books
SET price = price * 1.10
WHERE year_of_publication < 2015;

SELECT * FROM books;

-- Remove all members_backup who joined before 2020 from the members table.

DELETE FROM members_backup
WHERE date_of_membership < '2020-01-01';

SELECT * FROM members_backup;

-- Delete all books that have a NULL value in the author column.

DELETE FROM books
WHERE author IS NULL;

SELECT * FROM books;

-- Write a query to retrieve all books with price between $50 and $100.

SELECT *
FROM books
WHERE price BETWEEN 50 AND 100;


-- Retrieve the list of books sorted by author in ascending order and limit the results to the top 3 entries.

SELECT *
FROM books
ORDER BY author ASC
LIMIT 3;

-- Grant SELECT permission to a user named librarian on the books table.

FLUSH PRIVILEGES;
CREATE USER 'librarian'@'localhost' IDENTIFIED BY 'password123';

GRANT SELECT ON library_db.books TO 'librarian'@'localhost';


-- Grant INSERT and UPDATE permissions to the user admin on the members_backup table.

CREATE USER 'admin'@'localhost' IDENTIFIED BY 'your_password_here';

GRANT INSERT, UPDATE ON library_db.members_backup TO 'admin'@'localhost';

-- Revoke the INSERT privilege from the user librarian on the books table.

REVOKE INSERT ON library_db.books FROM 'librarian'@'localhost';

-- Revoke all permissions from user admin on the members table.

REVOKE ALL PRIVILEGES ON library_db.members_backup FROM 'admin'@'localhost';
FLUSH PRIVILEGES;

-- Use COMMIT after inserting multiple records into the books table, then make another insertion and perform a ROLLBACK.


START TRANSACTION;

INSERT INTO books (book_id, title, author, publisher, year_of_publication, price, genre) VALUES
(6, 'Moby Dick', 'Herman Melville', 'Harper & Brothers', 1951, 320.00, 'Adventure'),
(7, 'War and Peace', 'Leo Tolstoy', 'The Russian Messenger', 1969, 400.00, 'Historical');

COMMIT;

START TRANSACTION;

INSERT INTO books (book_id, title, author, publisher, year_of_publication, price, genre) VALUES
(8, 'Crime and Punishment', 'Fyodor Dostoevsky', 'The Russian Messenger', 1966, 350.00, 'Crime');

ROLLBACK;

SELECT * FROM books;


-- Set a SAVEPOINT before making updates to the members table, perform some updates, and then roll back to the SAVEPOINT.

START TRANSACTION;

SAVEPOINT before_update;

UPDATE members_backup
SET email = CONCAT(member_name, '@newdomain.com');

UPDATE members_backup
SET date_of_membership = '2025-01-01'
WHERE member_id = 2;

ROLLBACK TO SAVEPOINT before_update;

COMMIT;

SELECT * FROM members_backup;

-- Perform an INNER JOIN between books and authors tables to display the title of books and their respective authors' names.

SELECT b.title, a.first_name, a.last_name
FROM books b
INNER JOIN authors a
ON b.author = CONCAT(a.first_name, ' ', a.last_name);

-- Use a FULL OUTER JOIN to retrieve all records from the books and authors tables, including those with no matching entries in the other table.

SELECT b.title, a.first_name, a.last_name
FROM books b
LEFT JOIN authors a
ON b.author = CONCAT(a.first_name, ' ', a.last_name)

UNION

SELECT b.title, a.first_name, a.last_name
FROM books b
RIGHT JOIN authors a
ON b.author = CONCAT(a.first_name, ' ', a.last_name);

-- Group books by genre and display the total number of books in each genre. 

SELECT genre, COUNT(*) AS total_books
FROM books
GROUP BY genre;

-- Group members_backup by the year they joined and find the number of members who joined each year.

SELECT YEAR(date_of_membership) AS join_year, COUNT(*) AS total_members
FROM members_backup
GROUP BY YEAR(date_of_membership);

-- Write a stored procedure to retrieve all books by a particular author.

DELIMITER $$

CREATE PROCEDURE GetBooksByAuthor(IN author_name VARCHAR(100))
BEGIN
    SELECT *
    FROM books
    WHERE author = author_name;
END$$

DELIMITER ;

CALL GetBooksByAuthor('George Orwell');


-- Write a stored procedure that takes book_id as an argument and returns the price of the book.

DELIMITER $$

CREATE PROCEDURE GetBookPrice(IN b_id INT)
BEGIN
    SELECT title, price
    FROM books
    WHERE book_id = b_id;
END$$

DELIMITER ;

CALL GetBookPrice(3);

-- Create a view to show only the title, author, and price of books from the books table.

CREATE VIEW BooksView AS
SELECT title, author, price
FROM books;

SELECT * FROM BooksView;

-- Create a view to display members who joined before 2020.

CREATE VIEW MembersBefore2020 AS
SELECT *
FROM members_backup
WHERE date_of_membership < '2020-01-01';

SELECT * FROM MembersBefore2020;


-- Create a trigger to automatically update the last_modified timestamp of the books table whenever a record is updated.

ALTER TABLE books
ADD COLUMN last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP;

DELIMITER $$

CREATE TRIGGER update_last_modified
BEFORE UPDATE ON books
FOR EACH ROW
BEGIN
    SET NEW.last_modified = NOW();
END$$

DELIMITER ;


-- Create a trigger that inserts a log entry into a log_changes table whenever a DELETE operation is performed on the books table.

CREATE TABLE log_changes (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT,
    deleted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    info VARCHAR(255)
);

DELIMITER $$

CREATE TRIGGER log_book_deletes
AFTER DELETE ON books
FOR EACH ROW
BEGIN
    INSERT INTO log_changes (book_id, info)
    VALUES (OLD.book_id, CONCAT('Book "', OLD.title, '" deleted.'));
END$$

DELIMITER ;

-- Write a PL/SQL block to insert a new book into the books table and display a confirmation message.

INSERT INTO books (book_id, title, author, publisher, year_of_publication, price, genre)
VALUES (8, 'The Hobbit', 'J.R.R. Tolkien', 'George Allen & Unwin', 1937, 350.00, 'Fantasy');

SELECT 'Book "The Hobbit" inserted successfully!' AS Message;

SELECT COUNT(*) AS total_books FROM books;

-- Write a PL/SQL block to display the total number of books in the books table.

SELECT COUNT(*) AS total_books
FROM books;

DELIMITER $$

CREATE PROCEDURE GetTotalBooks()
BEGIN
    SELECT COUNT(*) AS total_books FROM books;
END$$

DELIMITER ;

-- Call the procedure
CALL GetTotalBooks();

-- Write a PL/SQL block to declare variables for book_id and price, assign values, and display the results.

DELIMITER $$

CREATE PROCEDURE ShowBookDetails()
BEGIN
    -- Declare variables
    DECLARE v_book_id INT DEFAULT 9;
    DECLARE v_price DECIMAL(10,2) DEFAULT 299.50;

    -- Display values
    SELECT v_book_id AS Book_ID, v_price AS Price;
END$$

DELIMITER ;

-- Call the procedure
CALL ShowBookDetails();


-- Write a PL/SQL block using constants and perform arithmetic operations on book prices.

DELIMITER $$

CREATE PROCEDURE PriceOperations()
BEGIN
    -- Declare constant (simulate using variables that are not changed)
    DECLARE const_discount DECIMAL(5,2) DEFAULT 10.00;

    -- Assume a book price
    DECLARE book_price DECIMAL(10,2) DEFAULT 350.00;
    DECLARE final_price DECIMAL(10,2);

    -- Perform arithmetic operation
    SET final_price = book_price - const_discount;

    -- Display result
    SELECT book_price AS Original_Price, const_discount AS Discount, final_price AS Final_Price;
END$$

DELIMITER ;

-- Call the procedure
CALL PriceOperations();

-- Write a PL/SQL block using IF-THEN-ELSE to check if a book's price is above $100and print a message accordingly.

DELIMITER $$

CREATE PROCEDURE CheckBookPrice(IN b_id INT)
BEGIN
    DECLARE b_price DECIMAL(10,2);

    -- Get the book price
    SELECT price INTO b_price
    FROM books
    WHERE book_id = b_id;

    -- Check price
    IF b_price > 100 THEN
        SELECT CONCAT('Book ID ', b_id, ' has a price above $100: $', b_price) AS Message;
    ELSE
        SELECT CONCAT('Book ID ', b_id, ' has a price below or equal to $100: $', b_price) AS Message;
    END IF;
END$$

DELIMITER ;

-- Example usage:
CALL CheckBookPrice(3);


-- Use a FOR LOOP in PL/SQL to display the details of all books one by one.
DELIMITER $$

CREATE PROCEDURE DisplayAllBooks()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE b_id INT;
    DECLARE b_title VARCHAR(100);
    DECLARE b_author VARCHAR(100);
    DECLARE b_price DECIMAL(10,2);

    -- Declare cursor
    DECLARE cur_books CURSOR FOR
        SELECT book_id, title, author, price FROM books;
    
    -- Declare handler for end of cursor
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    -- Open cursor
    OPEN cur_books;

    read_loop: LOOP
        FETCH cur_books INTO b_id, b_title, b_author, b_price;
        IF done THEN
            LEAVE read_loop;
        END IF;
        SELECT b_id AS Book_ID, b_title AS Title, b_author AS Author, b_price AS Price;
    END LOOP;

    CLOSE cur_books;
END$$

DELIMITER ;

-- Call the procedure:
CALL DisplayAllBooks();


-- Write a PL/SQL block using an explicit cursor to fetch and display all records from the members table.

DROP PROCEDURE IF EXISTS DisplayAllMembers;

DELIMITER $$

CREATE PROCEDURE DisplayAllMembers()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE m_id INT;
    DECLARE m_name VARCHAR(100);
    DECLARE m_date DATE;
    DECLARE m_email VARCHAR(100);

    -- Declare cursor
    DECLARE cur_members CURSOR FOR
        SELECT member_id, member_name, date_of_membership, email FROM members_backup;

    -- Handler for end of cursor
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    -- Open cursor
    OPEN cur_members;

    read_loop: LOOP
        FETCH cur_members INTO m_id, m_name, m_date, m_email;
        IF done THEN
            LEAVE read_loop;
        END IF;
        SELECT m_id AS Member_ID, m_name AS Name, m_date AS Membership_Date, m_email AS Email;
    END LOOP;

    CLOSE cur_members;
END$$

DELIMITER ;

-- Call the procedure:
CALL DisplayAllMembers();

-- Create a cursor to retrieve books by a particular author and display their titles.

DELIMITER $$

CREATE PROCEDURE GetBooksByAuthorCursor(IN author_name VARCHAR(100))
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE b_title VARCHAR(100);

    -- Declare cursor
    DECLARE cur_books CURSOR FOR
        SELECT title FROM books WHERE author = author_name;

    -- Handler for end of cursor
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    OPEN cur_books;

    read_loop: LOOP
        FETCH cur_books INTO b_title;
        IF done THEN
            LEAVE read_loop;
        END IF;
        SELECT b_title AS Title;
    END LOOP;

    CLOSE cur_books;
END$$

DELIMITER ;

-- Example usage:
CALL GetBooksByAuthorCursor('George Orwell');


-- Perform a transaction that includes inserting a new member, setting a SAVEPOINT,and rolling back to the savepoint after making updates.

START TRANSACTION;

-- Step 1: Insert a new member
INSERT INTO members_backup (member_id, member_name, date_of_membership, email)
VALUES (6, 'Sneha Kapoor', '2023-07-01', 'sneha.kapoor@example.com');

-- Step 2: Set a SAVEPOINT
SAVEPOINT before_update;

-- Step 3: Make some updates
UPDATE members_backup
SET email = 'sneha.k@example.com'
WHERE member_id = 6;

-- Step 4: Rollback to the savepoint
ROLLBACK TO SAVEPOINT before_update;

-- Step 5: Commit the transaction
COMMIT;

-- Verify results
SELECT * FROM members_backup;


-- Use COMMIT after successfully inserting multiple books into the books table, then use ROLLBACK to undo a set of changes made after a savepoint.

START TRANSACTION;

-- Step 1: Insert multiple books
INSERT INTO books (book_id, title, author, publisher, year_of_publication, price, genre)
VALUES
(9, 'The Catcher in the Rye', 'J.D. Salinger', 'Little, Brown and Company', 1951, 300.00, 'Fiction'),
(10, 'The Odyssey', 'Homer', 'Ancient Greece', 1980, 250.00, 'Epic');

-- Step 2: Commit the insertion
COMMIT;

-- Step 3: Start another transaction for changes
START TRANSACTION;

-- Step 4: Set a SAVEPOINT before making further changes
SAVEPOINT before_changes;

-- Step 5: Make additional insert/update
INSERT INTO books (book_id, title, author, publisher, year_of_publication, price, genre)
VALUES (11, 'Don Quixote', 'Miguel de Cervantes', 'Francisco de Robles', 1905, 320.00, 'Classic');

-- Step 6: Rollback to savepoint (undo the last insertion)
ROLLBACK TO SAVEPOINT before_changes;

-- Step 7: Commit the transaction
COMMIT;

-- Verify results
SELECT * FROM books;


