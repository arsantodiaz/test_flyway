-- R__Create_View_Employee_List.sql

-- Menggunakan CREATE OR ALTER (Fitur SQL Server 2016+)
-- Agar script ini bisa dijalankan berkali-kali tanpa error
CREATE OR ALTER VIEW vw_EmployeeSummary AS
SELECT 
    EmployeeID,
    FullName,
    Department,
    FORMAT(CreatedAt, 'yyyy-MM-dd') AS JoinDate
FROM 
    Employees;