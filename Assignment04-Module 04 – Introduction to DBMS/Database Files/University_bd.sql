-- Create a table courses with columns: course_id, course_name, and
-- course_credits. Set the course_id as the primary key.
-- Lab 2: Use the CREATE command to create a database university_db.

CREATE DATABASE university_db;
USE university_db;

CREATE TABLE courses(
course_id INT PRIMARY KEY,
course_name VARCHAR(50),
course_credits INT
);


-- Modify the courses table by adding a column course_duration using the ALTER command.

ALTER TABLE courses
ADD COLUMN course_duration VARCHAR(50);


-- Lab 2: Drop the course_credits column from the courses table.

ALTER TABLE courses
DROP COLUMN course_credits;


-- Insert three records into the courses table using the INSERT command.

INSERT INTO courses
VALUES
(1,'IT CAREER PATH BASICS', '8 months'),
(2,'Python', '12 months'),
(3,'React JS', '7 months');


-- Lab 2: Update the course duration of a specific course using the UPDATE command.

UPDATE courses SET course_duration = "6 months" WHERE course_id > 2;

-- Lab 3: Delete a course with a specific course_id from the courses table using the DELETE command.

SET SQL_SAFE_UPDATES = 0; 

DELETE FROM courses WHERE course_id = 3;

-- Lab 1: Retrieve all courses from the courses table using the SELECT statement.

SELECT * FROM courses;

-- Lab 2: Sort the courses based on course_duration in descending order using ORDER BY.
-- Lab 3: Limit the results of the SELECT query to show only the top two courses using LIMIT.

SELECT * FROM courses ORDER BY course_duration DESC LIMIT 2;

-- Lab 1: Create two new users user1 and user2 and grant user1 permission to SELECT from the courses table.

CREATE USER 'user1'@'localhost' IDENTIFIED BY 'password1';
CREATE USER 'user2'@'localhost' IDENTIFIED BY 'password2';

GRANT SELECT ON university_db.courses TO 'user1'@'localhost';


-- Lab 2: Revoke the INSERT permission from user1 and give it to user2.

REVOKE INSERT ON university_db.courses FROM 'user1'@'localhost';
GRANT INSERT ON university_db.courses TO 'user2'@'localhost';

-- Lab 1: Insert a few rows into the courses table and use COMMIT to save the changes.

START TRANSACTION;

INSERT INTO courses VALUES (4, 'Java', '10 months');
INSERT INTO courses VALUES (5, 'C++', '9 months');

COMMIT;

 
-- Lab 2: Insert additional rows, then use ROLLBACK to undo the last insert operation. 

START TRANSACTION;

INSERT INTO courses VALUES (6, 'Data Science', '11 months');
INSERT INTO courses VALUES (7, 'Machine Learning', '8 months');

ROLLBACK;

-- Lab 3: Create a SAVEPOINT before updating the courses table, and use it to roll back specific changes.

START TRANSACTION;

-- Create a SAVEPOINT
SAVEPOINT before_update;

-- Update a course
UPDATE courses SET course_duration = '5 months' WHERE course_id = 2;

-- Roll back only to the SAVEPOINT (undo update)
ROLLBACK TO before_update;

COMMIT;

-- Lab 1: Create two tables: departments and employees. 
-- Perform an INNER JOIN to display employees along with their respective departments. 

-- Create departments table
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

-- Create employees table
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

-- Insert sample data into departments
INSERT INTO departments VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Finance');

-- Insert sample data into employees
INSERT INTO employees VALUES
(101, 'Aman', 1),
(102, 'Rohit', 2),
(103, 'Neha', 1);

-- INNER JOIN: employees with their respective departments
SELECT e.emp_id, e.emp_name, d.dept_name
FROM employees e
INNER JOIN departments d ON e.dept_id = d.dept_id;


-- Lab 2: Use a LEFT JOIN to show all departments, even those without employees.

SELECT d.dept_id, d.dept_name, e.emp_id, e.emp_name
FROM departments d
LEFT JOIN employees e ON d.dept_id = e.dept_id;


-- Lab 1: Group employees by department and count the number of employees in each department using GROUP BY.

-- Count number of employees in each department
SELECT d.dept_name, COUNT(e.emp_id) AS total_employees
FROM departments d
LEFT JOIN employees e ON d.dept_id = e.dept_id
GROUP BY d.dept_name;

-- Lab 2: Use the AVG aggregate function to find the average salary of employees in each department.

ALTER TABLE employees ADD COLUMN salary INT;

UPDATE employees SET salary = 50000 WHERE emp_id = 101;
UPDATE employees SET salary = 40000 WHERE emp_id = 102;
UPDATE employees SET salary = 60000 WHERE emp_id = 103;

SELECT d.dept_name, AVG(e.salary) AS avg_salary
FROM departments d
LEFT JOIN employees e ON d.dept_id = e.dept_id
GROUP BY d.dept_name;

-- Lab 1: Write a stored procedure to retrieve all employees from the employees table based on department.

DELIMITER $$

CREATE PROCEDURE GetEmployeesByDepartment(IN deptName VARCHAR(50))
BEGIN
    SELECT e.emp_id, e.emp_name, d.dept_name, e.salary
    FROM employees e
    INNER JOIN departments d ON e.dept_id = d.dept_id
    WHERE d.dept_name = deptName;
END $$

DELIMITER ;

-- Call the procedure (example: IT department)
CALL GetEmployeesByDepartment('IT');

-- Lab 2: Write a stored procedure that accepts course_id as input and returns the course details.

DELIMITER $$

CREATE PROCEDURE GetCourseDetails(IN c_id INT)
BEGIN
    SELECT * 
    FROM courses
    WHERE course_id = c_id;
END $$

DELIMITER ;

-- Call the procedure (example: course_id = 2)
CALL GetCourseDetails(2);

-- Lab 1: Create a view to show all employees along with their department names.

CREATE VIEW employee_department_view AS
SELECT e.emp_id, e.emp_name, e.salary, d.dept_name
FROM employees e
INNER JOIN departments d ON e.dept_id = d.dept_id;

SELECT * FROM employee_department_view;


-- Lab 2: Modify the view to exclude employees whose salaries are below $50,000.

CREATE OR REPLACE VIEW employee_department_view AS
SELECT e.emp_id, e.emp_name, e.salary, d.dept_name
FROM employees e
INNER JOIN departments d ON e.dept_id = d.dept_id
WHERE e.salary >= 50000;

SELECT * FROM employee_department_view;

-- Lab 1: Create a trigger to automatically log changes to the employees table when a new employee is added.

CREATE TABLE employee_log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_id INT,
    action VARCHAR(50),
    action_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER $$

CREATE TRIGGER after_employee_insert
AFTER INSERT ON employees
FOR EACH ROW
BEGIN
    INSERT INTO employee_log(emp_id, action)
    VALUES (NEW.emp_id, 'New Employee Added');
END $$

DELIMITER ;


-- Lab 2: Create a trigger to update the last_modified timestamp whenever an employee record is updated.

ALTER TABLE employees ADD COLUMN last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP;


DELIMITER $$

CREATE TRIGGER before_employee_update
BEFORE UPDATE ON employees
FOR EACH ROW
BEGIN
    SET NEW.last_modified = CURRENT_TIMESTAMP;
END $$

DELIMITER ;

-- Lab 1: Write a PL/SQL block to print the total number of employees from the employees table.

SELECT COUNT(*) AS total_employees
FROM employees;

DELIMITER $$

CREATE PROCEDURE GetTotalEmployees()
BEGIN
    DECLARE v_total INT;

    -- Count total employees into variable
    SELECT COUNT(*) INTO v_total FROM employees;

    -- Print result
    SELECT CONCAT('Total number of employees: ', v_total) AS message;
END$$

DELIMITER ;

-- Call the procedure
CALL GetTotalEmployees();

-- Lab 1: Write a PL/SQL block using an IF-THEN condition to check the department of an employee.

DELIMITER $$

CREATE PROCEDURE CheckEmployeeDepartment(IN empID INT)
BEGIN
    DECLARE empDept VARCHAR(50);

    -- Get the department of the employee
    SELECT d.dept_name INTO empDept
    FROM employees e
    INNER JOIN departments d ON e.dept_id = d.dept_id
    WHERE e.emp_id = empID;

    -- Check the department using IF-THEN
    IF empDept = 'IT' THEN
        SELECT CONCAT('Employee ', empID, ' works in IT Department') AS message;
    ELSE
        SELECT CONCAT('Employee ', empID, ' works in ', empDept, ' Department') AS message;
    END IF;
END$$

DELIMITER ;

-- Call the procedure for employee 101
CALL CheckEmployeeDepartment(101);


-- Lab 2: Use a FOR LOOP to iterate through employee records and display their names.

DELIMITER $$

CREATE PROCEDURE ListEmployeeNames()
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE empName VARCHAR(50);
    DECLARE cur CURSOR FOR SELECT emp_name FROM employees;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    OPEN cur;

    read_loop: LOOP
        FETCH cur INTO empName;
        IF done THEN
            LEAVE read_loop;
        END IF;
        SELECT empName AS Employee_Name;
    END LOOP;

    CLOSE cur;
END$$

DELIMITER ;

-- Call the procedure
CALL ListEmployeeNames();

-- Lab 1: Write a PL/SQL block using an explicit cursor to retrieve and display employee details.

DELIMITER $$

CREATE PROCEDURE GetEmployeeDetails()
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE v_emp_id INT;
    DECLARE v_emp_name VARCHAR(50);
    DECLARE v_salary DECIMAL(10,2);
    DECLARE v_dept_id INT;

    -- Declare cursor
    DECLARE cur_emp CURSOR FOR 
        SELECT emp_id, emp_name, salary, dept_id FROM employees;

    -- Handler for end of cursor
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    OPEN cur_emp;

    read_loop: LOOP
        FETCH cur_emp INTO v_emp_id, v_emp_name, v_salary, v_dept_id;
        IF done THEN
            LEAVE read_loop;
        END IF;
        SELECT CONCAT('ID: ', v_emp_id, ', Name: ', v_emp_name, 
                      ', Salary: ', v_salary, ', Dept_ID: ', v_dept_id) AS Employee_Details;
    END LOOP;

    CLOSE cur_emp;
END$$

DELIMITER ;

-- Call the procedure
CALL GetEmployeeDetails();


-- Lab 2: Create a cursor to retrieve all courses and display them one by one.

DELIMITER $$

CREATE PROCEDURE GetAllCourses()
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE v_course_id INT;
    DECLARE v_course_name VARCHAR(50);
    DECLARE v_course_duration VARCHAR(50);

    -- Declare cursor
    DECLARE cur_course CURSOR FOR 
        SELECT course_id, course_name, course_duration FROM courses;

    -- Handler for end of cursor
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    OPEN cur_course;

    read_loop: LOOP
        FETCH cur_course INTO v_course_id, v_course_name, v_course_duration;
        IF done THEN
            LEAVE read_loop;
        END IF;
        SELECT CONCAT('Course ID: ', v_course_id, ', Name: ', v_course_name, 
                      ', Duration: ', v_course_duration) AS Course_Details;
    END LOOP;

    CLOSE cur_course;
END$$

DELIMITER ;

-- Call the procedure
CALL GetAllCourses();

-- Lab 1: Perform a transaction where you create a savepoint, insert records, then rollback to the savepoint.

-- Start a transaction
START TRANSACTION;

-- Insert a record
INSERT INTO courses(course_id, course_name, course_duration) 
VALUES (10, 'Angular', '6 months');

-- Create a savepoint
SAVEPOINT before_insert;

-- Insert more records
INSERT INTO courses(course_id, course_name, course_duration) 
VALUES (11, 'Node JS', '8 months');

INSERT INTO courses(course_id, course_name, course_duration) 
VALUES (12, 'Django', '10 months');

-- Rollback to the savepoint (undo records 11 & 12, keep 10)
ROLLBACK TO SAVEPOINT before_insert;

-- Commit the transaction
COMMIT;

-- Check the table
SELECT * FROM courses;

-- Lab 2: Commit part of a transaction after using a savepoint and then rollback the remaining changes.

-- Start a transaction
START TRANSACTION;

-- Insert first record
INSERT INTO courses(course_id, course_name, course_duration) 
VALUES (13, 'SQL', '5 months');

-- Commit this part
COMMIT;

-- Start another transaction
START TRANSACTION;

-- Insert more records
INSERT INTO courses(course_id, course_name, course_duration) 
VALUES (14, 'NoSQL', '6 months');

INSERT INTO courses(course_id, course_name, course_duration) 
VALUES (15, 'MongoDB', '7 months');

-- Create a savepoint
SAVEPOINT before_rollback;

-- Insert one more record
INSERT INTO courses(course_id, course_name, course_duration) 
VALUES (16, 'Redis', '4 months');

-- Rollback to savepoint (undo only the last insert 16)
ROLLBACK TO SAVEPOINT before_rollback;

-- Commit the remaining transaction (14 & 15 remain)
COMMIT;

-- Check the table
SELECT * FROM courses;

