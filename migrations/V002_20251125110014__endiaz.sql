-- V1__Create_Table_Employees.sql

CREATE TABLE Employees (
    EmployeeID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) UNIQUE NOT NULL,
    CreatedAt DATETIME DEFAULT GETDATE()
);

-- Menambahkan Index untuk performa pencarian email
CREATE INDEX IDX_Employees_Email ON Employees(Email);