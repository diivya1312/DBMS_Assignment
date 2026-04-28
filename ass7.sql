                -- Assignment 7


-- 1. Create Departments Table (Create first – parent table)
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY AUTO_INCREMENT,
    DeptName VARCHAR(100) UNIQUE NOT NULL,
    HOD VARCHAR(100) NOT NULL
);

-- 2. Create Students Table
CREATE TABLE Students (
    StudentID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Age INT CHECK (Age >= 18),
    DepartmentID INT,
    CGPA DECIMAL(3,2) CHECK (CGPA BETWEEN 0 AND 10),
    FOREIGN KEY (DepartmentID) 
    REFERENCES Departments(DepartmentID)
    ON DELETE SET NULL
);

-- 3. Create Courses Table
CREATE TABLE Courses (
    CourseID VARCHAR(10) PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) 
    REFERENCES Departments(DepartmentID)
    ON DELETE CASCADE
);

-- 4. Create Enrollments Table
CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY AUTO_INCREMENT,
    StudentID INT,
    CourseID VARCHAR(10),
    Marks INT CHECK (Marks BETWEEN 0 AND 100),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID),
    UNIQUE (StudentID, CourseID)
);


-- 1. Find students who have a CGPA higher than the university average CGPA
SELECT *
FROM Students
WHERE CGPA > (SELECT AVG(CGPA) FROM Students);


-- 2. Find students who have never enrolled in any course
SELECT *
FROM Students
WHERE StudentID NOT IN (SELECT StudentID FROM Enrollments);


-- 3. Get courses that have no students enrolled
SELECT *
FROM Courses
WHERE CourseID NOT IN (SELECT CourseID FROM Enrollments);


-- 4. Get students enrolled in courses offered by the 'Computer Sci' department
SELECT *
FROM Students
WHERE StudentID IN (
    SELECT StudentID
    FROM Enrollments
    WHERE CourseID IN (
        SELECT CourseID
        FROM Courses
        WHERE DepartmentID = (
            SELECT DepartmentID
            FROM Departments
            WHERE DeptName = 'Computer Sci'
        )
    )
);


-- 5. Find students who have the same age as the oldest student
SELECT *
FROM Students
WHERE Age = (SELECT MAX(Age) FROM Students);


-- 6. Retrieve courses where at least one student scored more than 85 marks
SELECT *
FROM Courses
WHERE CourseID IN (
    SELECT CourseID
    FROM Enrollments
    WHERE Marks > 85
);


-- 7. Find the highest CGPA in each department
SELECT DepartmentID, MAX(CGPA) AS HighestCGPA
FROM Students
GROUP BY DepartmentID;


-- 8. Get students who have enrolled in more than one course
SELECT *
FROM Students
WHERE StudentID IN (
    SELECT StudentID
    FROM Enrollments
    GROUP BY StudentID
    HAVING COUNT(*) > 1
);


-- 9. Get the department with the most students enrolled
SELECT DeptName
FROM Departments
WHERE DepartmentID = (
    SELECT DepartmentID
    FROM Students
    GROUP BY DepartmentID
    ORDER BY COUNT(*) DESC
    LIMIT 1
);


-- 10. Find students who are not enrolled in any course
SELECT *
FROM Students
WHERE StudentID NOT IN (SELECT StudentID FROM Enrollments);


-- 11. Retrieve students who scored below the average marks in their courses
SELECT *
FROM Students s
WHERE s.StudentID IN (
    SELECT e.StudentID
    FROM Enrollments e
    WHERE e.Marks < (
        SELECT AVG(Marks)
        FROM Enrollments
        WHERE CourseID = e.CourseID
    )
);


-- 12. Find the department where the highest CGPA student belongs
SELECT DeptName
FROM Departments
WHERE DepartmentID = (
    SELECT DepartmentID
    FROM Students
    WHERE CGPA = (SELECT MAX(CGPA) FROM Students)
);


-- 13. Find the department with the highest number of students enrolled
SELECT DeptName
FROM Departments
WHERE DepartmentID = (
    SELECT DepartmentID
    FROM Students
    GROUP BY DepartmentID
    ORDER BY COUNT(*) DESC
    LIMIT 1
);


-- 14. Get courses where the lowest score is higher than 70
SELECT *
FROM Courses
WHERE CourseID IN (
    SELECT CourseID
    FROM Enrollments
    GROUP BY CourseID
    HAVING MIN(Marks) > 70
);


-- 15. Retrieve students who have the same CGPA as 'Alice'
SELECT *
FROM Students
WHERE CGPA = (
    SELECT CGPA
    FROM Students
    WHERE Name = 'Alice'
);


-- 16. Get the course where the maximum number of students have enrolled
SELECT *
FROM Courses
WHERE CourseID = (
    SELECT CourseID
    FROM Enrollments
    GROUP BY CourseID
    ORDER BY COUNT(*) DESC
    LIMIT 1
);


-- 17. Find students who are enrolled in more than two courses
SELECT *
FROM Students
WHERE StudentID IN (
    SELECT StudentID
    FROM Enrollments
    GROUP BY StudentID
    HAVING COUNT(*) > 2
);


-- 18. Retrieve students who have scored the highest marks in any course
SELECT DISTINCT s.*
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
WHERE e.Marks = (
    SELECT MAX(Marks)
    FROM Enrollments
    WHERE CourseID = e.CourseID
);


-- 19. Get the department with the lowest average CGPA
SELECT DeptName
FROM Departments
WHERE DepartmentID = (
    SELECT DepartmentID
    FROM Students
    GROUP BY DepartmentID
    ORDER BY AVG(CGPA) ASC
    LIMIT 1
);


-- 20. Find the course in which the maximum number of students have failed (Marks < 40)
SELECT *
FROM Courses
WHERE CourseID = (
    SELECT CourseID
    FROM Enrollments
    WHERE Marks < 40
    GROUP BY CourseID
    ORDER BY COUNT(*) DESC
    LIMIT 1
);