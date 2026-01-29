CREATE DATABASE CompanyDB;
GO
USE CompanyDB;
GO

CREATE TABLE Departments (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Name VARCHAR(100) NOT NULL,
    Location VARCHAR(100)
);

CREATE TABLE Employees (
    Id INT PRIMARY KEY IDENTITY(1,1),
    FullName VARCHAR(100) NOT NULL,
    Salary DECIMAL(12,2),
    DepartmentId INT NULL,
    CONSTRAINT FK_Employees_Departments
        FOREIGN KEY (DepartmentId)
        REFERENCES Departments(Id)
        ON DELETE SET NULL
);

CREATE TABLE Projects (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Title VARCHAR(100) NOT NULL,
    Budget DECIMAL(12,2),
    ManagerId INT NULL,
    CONSTRAINT FK_Projects_Employees
        FOREIGN KEY (ManagerId)
        REFERENCES Employees(Id)
        ON DELETE SET NULL
);

CREATE TABLE EmployeeProjects (
    EmployeeId INT,
    ProjectId INT,
    AssignedDate DATE,
    CONSTRAINT PK_EmployeeProjects PRIMARY KEY (EmployeeId, ProjectId),

    CONSTRAINT FK_EP_Employee
        FOREIGN KEY (EmployeeId)
        REFERENCES Employees(Id)
        ON DELETE CASCADE,

    CONSTRAINT FK_EP_Project
        FOREIGN KEY (ProjectId)
        REFERENCES Projects(Id)
        ON DELETE CASCADE
);

INSERT INTO Departments (Name, Location)
VALUES
('IT', 'Baku'),
('HR', 'Ganja'),
('Finance', 'Sumqayit'),
('Marketing', 'Baku');

INSERT INTO Projects (Title, Budget, ManagerId)
VALUES
('CRM System', 20000, 1),
('Website Redesign', 15000, 2),
('Mobile App', 30000, 4),
('HR Automation', 8000, NULL);

INSERT INTO EmployeeProjects (EmployeeId, ProjectId, AssignedDate)
VALUES
(1, 1, '2024-01-10'),
(2, 1, '2024-01-15'),
(2, 2, '2024-02-01'),
(3, 4, '2024-03-01'),
(4, 3, '2024-02-20');

DELETE FROM Departments WHERE Id = 1;

DELETE FROM Employees WHERE Id = 2;

DELETE FROM Projects WHERE Id = 2;


SELECT
    d.Name,
    COUNT(e.Id) AS EmployeeCount
FROM Departments d
LEFT JOIN Employees e ON e.DepartmentId = d.Id
GROUP BY d.Name;

SELECT
    e.FullName,
    p.Title,
    ep.AssignedDate
FROM Employees e
LEFT JOIN EmployeeProjects ep ON e.Id = ep.EmployeeId
LEFT JOIN Projects p ON ep.ProjectId = p.Id;


SELECT
    p.Title,
    e.FullName AS ManagerName
FROM Projects p
JOIN Employees e ON p.ManagerId = e.Id;

SELECT
    e.FullName
FROM Employees e
LEFT JOIN EmployeeProjects ep ON e.Id = ep.EmployeeId
WHERE ep.EmployeeId IS NULL;

SELECT
    FullName
FROM Employees
WHERE DepartmentId IS NULL;
