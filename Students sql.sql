
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50) NOT NULL UNIQUE
);


CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Age INT CHECK (Age >= 17),
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);


CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(50) NOT NULL,
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);


INSERT INTO Departments VALUES (1, 'Computer Science');
INSERT INTO Departments VALUES (2, 'Mechanical');
INSERT INTO Departments VALUES (3, 'Electrical');
INSERT INTO Departments VALUES (4, 'Civil');
INSERT INTO Departments VALUES (5, 'Electronics');


INSERT INTO Students VALUES (101, 'Sai', 18, 1);
INSERT INTO Students VALUES (102, 'Rohan', 21, 5);
INSERT INTO Students VALUES (103, 'Likhitha', 20, 2);
INSERT INTO Students VALUES (104, 'Vaishnavi', 22, 1);
INSERT INTO Students VALUES (105, 'Krishna', 19, 3);


INSERT INTO Courses VALUES (201, 'DBMS', 1);
INSERT INTO Courses VALUES (202, 'DSA', 2);
INSERT INTO Courses VALUES (203, 'NLP', 3);
INSERT INTO Courses VALUES (204, 'ML', 4);
INSERT INTO Courses VALUES (205, 'AI', 1);

SELECT * FROM Students
WHERE Age > 20;

SELECT C.CourseID, C.CourseName
FROM Courses C
JOIN Departments D ON C.DepartmentID = D.DepartmentID
WHERE D.DepartmentName = 'Computer Science';

SELECT S.StudentID, S.Name, S.Age
FROM Students S
JOIN Departments D ON S.DepartmentID = D.DepartmentID
WHERE D.DepartmentName = 'Electronics';

SELECT * FROM Students
WHERE Age BETWEEN 18 AND 22;

SELECT S.Name AS StudentName, D.DepartmentName
FROM Students S
INNER JOIN Departments D ON S.DepartmentID = D.DepartmentID;

SELECT C.CourseName, D.DepartmentName
FROM Courses C
LEFT JOIN Departments D ON C.DepartmentID = D.DepartmentID;

SELECT S.Name, C.CourseName
FROM Students S
RIGHT JOIN Courses C ON S.DepartmentID = C.DepartmentID;

