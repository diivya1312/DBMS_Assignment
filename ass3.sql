        -- assignment 3

-- 1. Create a database named StudentManagement
CREATE DATABASE StudentManagement;
USE StudentManagement;

-- 2. Define the following tables with appropriate constraints
-- Table 2: Courses (Create this first because of FOREIGN KEY dependency)
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY NOT NULL,
    CourseName VARCHAR(100) NOT NULL UNIQUE,
    Credits INT DEFAULT 3
);

-- Table 1: Students
CREATE TABLE Students (
    StudentID INT PRIMARY KEY NOT NULL,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50),
    Email VARCHAR(100) UNIQUE,
    DOB DATE NOT NULL,
    CourseID INT,
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

-- 3. Insert records into the tables while ensuring the constraints are not violated
-- Insert into Courses
INSERT INTO Courses (CourseID, CourseName, Credits) VALUES
(1, 'Computer Science', 3),
(2, 'Electronics', 3),
(3, 'Mechanical', 3);

-- Insert into Students
INSERT INTO Students (StudentID, FirstName, LastName, Email, DOB, CourseID) VALUES
(101, 'John', 'Doe', 'john@example.com', '2001-05-10', 1),
(102, 'Jane', 'Smith', 'jane@example.com', '1999-08-15', 2),
(103, 'Alice', 'Brown', 'alice@example.com', '2002-03-22', 1),
(104, 'Bob', 'White', 'bob@example.com', '2000-11-30', NULL);  -- No course

-- Test 1: Insert a NULL value into a NOT NULL column
INSERT INTO Students (StudentID, FirstName, Email, DOB)
VALUES (105, NULL, 'test1@example.com', '2001-01-01');

-- Test 2: Insert a duplicate value in the UNIQUE column
INSERT INTO Students (StudentID, FirstName, Email, DOB)
VALUES (106, 'Sam', 'john@example.com', '2001-01-01');

-- Test 3: Insert a record with an invalid FOREIGN KEY reference
INSERT INTO Students (StudentID, FirstName, Email, DOB, CourseID)
VALUES (107, 'Tom', 'tom@example.com', '2001-01-01', 10);

-- 1. Write a query to display the names of students who were born after the year 2000.
SELECT FirstName, LastName
FROM Students
WHERE YEAR(DOB) > 2000;

-- 2. Write a query to update the course credits for "Computer Science" to 4.
UPDATE Courses
SET Credits = 4
WHERE CourseName = 'Computer Science';

-- 3. Write a query to delete a student record whose email is 'test@example.com'
DELETE FROM Students
WHERE Email = 'test@example.com';

-- 4. Write a query to find students who are not enrolled in any course.
SELECT *
FROM Students
WHERE CourseID IS NULL;

-- 5. Test the UNIQUE constraint by inserting a duplicate email into the Students table.
INSERT INTO Students (StudentID, FirstName, Email, DOB)
VALUES (108, 'Alex', 'john@example.com', '2002-02-02');

-- 6. Test the FOREIGN KEY constraint by inserting a student with a CourseID that does not exist in the Courses table
INSERT INTO Students (StudentID, FirstName, Email, DOB, CourseID)
VALUES (109, 'Chris', 'chris@example.com', '2002-02-02', 99);

