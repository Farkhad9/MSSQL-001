CREATE DATABASE WorkersDB;
USE WorkersDB;
CREATE TABLE Departments
(
    Id INT IDENTITY PRIMARY KEY,
    Name NVARCHAR(50) NOT NULL UNIQUE
);
CREATE TABLE Workers
(
    Id INT IDENTITY PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    Age INT CHECK (Age BETWEEN 18 AND 65),
    Salary DECIMAL(10,2) CHECK (Salary > 0),
    HireDate DATE DEFAULT GETDATE(),
    DepartmentId INT NOT NULL,

    CONSTRAINT FK_Workers_Departments
        FOREIGN KEY (DepartmentId) REFERENCES Departments(Id)
);
INSERT INTO Departments (Name)
VALUES ('IT'), ('HR'), ('Accounting'), ('Production');

INSERT INTO Workers (FullName, Age, Salary, DepartmentId)
VALUES
('Ali Mammadov', 25, 1200, 1),
('Nicat Veliyev', 30, 1800, 1),
('Elvin Hasanov', 40, 1500, 3),
('Kamran Aliyev', 35, 1100, 4),
('Orxan Abbasov', 28, 900, 2);
SELECT * FROM Workers;
SELECT FullName, Salary
FROM Workers
WHERE Salary > 1200;
SELECT 
    w.FullName,
    w.Salary,
    d.Name AS Department
FROM Workers w
JOIN Departments d ON w.DepartmentId = d.Id;
SELECT 
    d.Name AS Department,
    AVG(w.Salary) AS AvgSalary
FROM Workers w
JOIN Departments d ON w.DepartmentId = d.Id
GROUP BY d.Name;
SELECT FullName, Age
FROM Workers
WHERE Age < 30;
SELECT MAX(Salary) AS MaxSalary
FROM Workers;
