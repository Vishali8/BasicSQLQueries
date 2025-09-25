USE StudentDB

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Age INT,
    Grade CHAR(2),
    City VARCHAR(50),
    EnrollmentDate DATE
);

--Inserting some sample data
INSERT INTO Students (StudentID, FirstName, LastName, Age, Grade, City, EnrollmentDate)
VALUES 
(101, 'Dhinesh', 'Kumar', 21, 'A', 'Salem', '2023-06-15'),
(102, 'Priya', 'Raman', 20, 'B', 'Chennai', '2023-07-01'),
(103, 'Arjun', 'Mehta', 22, 'C', 'Coimbatore', '2022-08-20'),
(104, 'Sneha', 'Raj', 19, 'A', 'Madurai', '2023-01-10'),
(105, 'Vikram', 'Singh', 23, 'B', 'Trichy', '2022-12-05'),
(106, 'Anjali', 'Nair', 20, 'A', 'Salem', '2023-03-18'),
(107, 'Karthik', 'Das', 21, 'C', 'Chennai', '2023-04-22'),
(108, 'Meena', 'Iyer', 22, 'B', 'Madurai', '2022-11-30'),
(109, 'Ravi', 'Sharma', 20, 'A', 'Coimbatore', '2023-05-12'),
(110, 'Divya', 'Menon', 19, 'B', 'Trichy', '2023-06-01');


-- Select all columns
SELECT * FROM Students;

--selecting specific columns
SELECT FirstName, LastName, Grade FROM Students;

--filter with WHERE, AND, OR
SELECT * FROM Students
WHERE Grade = 'A' AND City = 'Salem';

--Using LIKE AND BETWEEN
SELECT FirstName, LastName, Age FROM Students
WHERE FirstName LIKE 'D%' AND Age BETWEEN 18 AND 22;

--Sort with ORDER BY
SELECT * FROM Students
ORDER BY EnrollmentDate DESC;

--Limit result using TOP
SELECT TOP 5 * FROM Students
ORDER BY Age DESC;

--filter by Grade and City
SELECT * FROM Students
WHERE Grade = 'A' AND City = 'Salem';