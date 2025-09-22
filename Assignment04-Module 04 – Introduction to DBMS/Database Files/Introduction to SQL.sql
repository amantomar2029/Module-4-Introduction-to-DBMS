-- Create a new database named school_db and a table called students with the 
-- following columns: student_id, student_name, age, class, and address.

CREATE DATABASE school_db;
USE school_db;
CREATE TABLE students(
student_id INT PRIMARY KEY,
student_name VARCHAR(50),
age INT,
class INT,
address VARCHAR(50)
);


--  Insert five records into the students table and retrieve all records using the SELECT statement.

INSERT INTO students
VALUES
(1,'AMAN SINGH TOMAR',24,12,'AHEMDABAD'),
(2,'ADITYA PARIHAR',23,12,'MATHURA'),
(3,'AJEET SINGH TOMAR',22,12,'PALWAL'),
(4,'YASH GUPTA',5,12,'REWA'),
(5,'HIMANSHU SHARMA',5,12,'MUMBAI');

SELECT * FROM students;

-- Write SQL queries to retrieve specific columns (student_name and age) from the students table

SELECT student_name, age
FROM students;

--  Write SQL queries to retrieve all students whose age is greater than 10

SELECT * FROM students WHERE age > 10;

-- Create a table teachers with the following columns: teacher_id (Primary Key),
-- teacher_name (NOT NULL), subject (NOT NULL), and email (UNIQUE).


-- Implement a FOREIGN KEY constraint to relate the teacher_id from the
-- teachers table with the students table

CREATE TABLE teachers (
    teacher_id INT PRIMARY KEY,
    teacher_name VARCHAR(50) NOT NULL,
    subject VARCHAR(50) NOT NULL,
    email VARCHAR(50) UNIQUE,
    student_id INT,
	FOREIGN KEY (student_id) REFERENCES students(student_id)
	ON UPDATE CASCADE
	ON DELETE CASCADE
);

INSERT INTO teachers
VALUES
(1,'Dhruv','C/C++/MySql','dhruv@gmail.com',1),
(2,'Sandeep','Frontend','sappal@gmail.com',3),
(3,'Priyank','Backend','pk@gmail.com',2),
(4,'Mayank','IOT','mk.itm@gmail.com',1);

-- Lab 1: Drop the teachers table from the school_db database.

DROP TABLE teachers;

-- Lab 2: Drop the students table from the school_db database and verify that the table has been removed.

DROP TABLE students;
SELECT * FROM students;








