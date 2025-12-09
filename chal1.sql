CREATE DATABASE IF NOT EXISTS ChallengeDB;
USE ChallengeDB;
DROP TABLE IF EXISTS Employees;
CREATE TABLE Employees (
    EmpID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(40) NOT NULL,
    LastName VARCHAR(40) NOT NULL,
    Email VARCHAR(50) NOT NULL UNIQUE,
    JobTitle VARCHAR(40) NOT NULL,
    HireDate DATE NOT NULL,
    Salary DECIMAL(10, 2) NOT NULL,
    CHECK (
        Salary BETWEEN 15000 AND 50000
    )
);
DROP TABLE IF EXISTS Customers;
CREATE TABLE Customers (
    CustID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(40) NOT NULL,
    LastName VARCHAR(40) NOT NULL,
    Email VARCHAR(50) NOT NULL UNIQUE,
    Province VARCHAR(40) NOT NULL DEFAULT 'Ontario',
    City VARCHAR(40) NOT NULL
);
INSERT INTO Employees (
        FirstName,
        LastName,
        Email,
        JobTitle,
        HireDate,
        Salary
    )
VALUES (
        'Alice',
        'Johnson',
        'alice.johnson@example.com',
        'Developer',
        '2022-01-15',
        28000.00
    ),
    (
        'Bob',
        'Smith',
        'bob.smith@example.com',
        'Manager',
        '2021-03-01',
        42000.00
    ),
    (
        'Carol',
        'Brown',
        'carol.brown@example.com',
        'Developer',
        '2023-07-10',
        32000.00
    );
INSERT INTO Customers (FirstName, LastName, Email, Province, City)
VALUES (
        'David',
        'Miller',
        'david.miller@example.com',
        'Ontario',
        'Toronto'
    ),
    (
        'Emma',
        'Wilson',
        'emma.wilson@example.com',
        'Ontario',
        'Ottawa'
    ),
    (
        'Frank',
        'Martin',
        'frank.martin@example.com',
        'British Columbia',
        'Vancouver'
    );
SELECT *
FROM Employees;
SELECT AVG(Salary) AS AverageSalary
FROM Employees;
SELECT JobTitle,
    AVG(Salary) AS AverageSalaryByJobTitle
FROM Employees
GROUP BY JobTitle;
UPDATE Customers
SET City = 'Mississauga'
WHERE CustID = 1;
SELECT *
FROM Customers;