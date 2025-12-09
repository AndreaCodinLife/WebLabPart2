CREATE DATABASE IF NOT EXISTS CommercialWebDB;
USE CommercialWebDB;
DROP TABLE IF EXISTS Invoices;
DROP TABLE IF EXISTS Customers;
CREATE TABLE Customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(20),
    LastName VARCHAR(20),
    Email VARCHAR(50) NOT NULL UNIQUE,
    Province VARCHAR(40) NOT NULL,
    BirthDate DATE NOT NULL,
    City VARCHAR(40) NOT NULL
);
CREATE TABLE Invoices (
    InvoiceID INT AUTO_INCREMENT PRIMARY KEY,
    InvoiceDate DATE NOT NULL,
    InvoiceNote TEXT,
    InvoiceDiscount DECIMAL(10, 2),
    InvoiceTotal DECIMAL(10, 2) NOT NULL,
    CustomerID INT NOT NULL,
    CONSTRAINT fk_Invoices_Customers FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
ALTER TABLE Invoices DROP COLUMN InvoiceDiscount;
ALTER TABLE Customers
MODIFY FirstName VARCHAR(40) NOT NULL;
ALTER TABLE Customers
MODIFY LastName VARCHAR(40) NOT NULL;
ALTER TABLE Customers
ADD Phone VARCHAR(20) NULL
AFTER Email;
INSERT INTO Customers (
        FirstName,
        LastName,
        Email,
        Phone,
        Province,
        BirthDate,
        City
    )
VALUES (
        'Alice',
        'Martin',
        'alice.martin@example.com',
        '555-1111',
        'Ontario',
        '1985-04-10',
        'Toronto'
    ),
    (
        'Bob',
        'Johnson',
        'bob.johnson@example.com',
        '555-2222',
        'Quebec',
        '1978-09-23',
        'Montreal'
    ),
    (
        'Carol',
        'Lopez',
        'carol.lopez@example.com',
        NULL,
        'Ontario',
        '1992-12-01',
        'Ottawa'
    ),
    (
        'David',
        'Nguyen',
        'david.nguyen@example.com',
        '555-3333',
        'British Columbia',
        '1980-06-15',
        'Vancouver'
    );
INSERT INTO Invoices (
        InvoiceDate,
        InvoiceNote,
        InvoiceTotal,
        CustomerID
    )
VALUES (
        '2025-01-10',
        'First order from Alice',
        120.50,
        1
    ),
    (
        '2025-02-05',
        'Second order from Alice',
        250.00,
        1
    ),
    (
        '2025-01-15',
        'Order from Bob',
        300.75,
        2
    ),
    (
        '2025-03-01',
        'Order from Carol',
        150.00,
        3
    ),
    (
        '2025-03-10',
        'First order from David',
        500.00,
        4
    ),
    (
        '2025-04-01',
        'Second order from David',
        220.90,
        4
    );
UPDATE Customers
SET City = 'Paris'
WHERE CustomerID = 1;
UPDATE Invoices
SET InvoiceTotal = InvoiceTotal + 10
WHERE InvoiceTotal > 200;
SELECT CONCAT(c.FirstName, ' ', c.LastName) AS `Full Name`,
    c.CustomerID,
    i.InvoiceID,
    i.InvoiceDate,
    i.InvoiceTotal,
    i.InvoiceNote
FROM Customers c
    INNER JOIN Invoices i ON c.CustomerID = i.CustomerID;
SELECT CONCAT(c.FirstName, ' ', c.LastName) AS `Full Name`,
    i.InvoiceID,
    i.InvoiceTotal
FROM Invoices i
    INNER JOIN Customers c ON i.CustomerID = c.CustomerID
WHERE i.InvoiceTotal = (
        SELECT MAX(InvoiceTotal)
        FROM Invoices
    );
SELECT CONCAT(FirstName, ' ', LastName) AS `Full Name`,
    BirthDate
FROM Customers
ORDER BY BirthDate ASC;
SELECT CONCAT(c.FirstName, ' ', c.LastName) AS `Full Name`,
    c.City,
    i.InvoiceID,
    i.InvoiceDate,
    i.InvoiceTotal
FROM Customers c
    INNER JOIN Invoices i ON c.CustomerID = i.CustomerID
WHERE i.InvoiceTotal > 200
ORDER BY i.InvoiceTotal DESC;
SELECT CONCAT(c.FirstName, ' ', c.LastName) AS `Full Name`,
    SUM(i.InvoiceTotal) AS `Total Spent`
FROM Customers c
    INNER JOIN Invoices i ON c.CustomerID = i.CustomerID
GROUP BY c.CustomerID,
    c.FirstName,
    c.LastName
HAVING SUM(i.InvoiceTotal) > 300
ORDER BY `Total Spent` DESC;