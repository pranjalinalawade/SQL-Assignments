CREATE DATABASE COMPANY;
USE COMPANY;

CREATE TABLE EmployeeDetails ( 
EmpId INT PRIMARY KEY, 
FullName VARCHAR(100), 
ManagerId INT, 
DateOfJoining DATE, 
City VARCHAR(100) 
); 

INSERT INTO EmployeeDetails (EmpId, FullName, ManagerId, 
DateOfJoining, City) VALUES 
(101, 'Alice Johnson', 321, '2022-05-15', 'New York'), 
(102, 'Bob Smith', 876, '2020-03-12', 'Los Angeles'), 
(103, 'Charlie Brown', 986, '2021-08-23', 'Chicago'), 
(104, 'David Williams', 876, '2019-11-05', 'Houston'), 
(105, 'Eve Davis', 321, '2023-01-07', 'Phoenix'), 
(106, 'Frank Miller', 986, '2018-12-19', 'Philadelphia'), 
(107, 'Grace Wilson', 876, '2022-03-28', 'San Antonio'), 
(108, 'Hank Moore', 321, '2021-09-14', 'San Diego'), 
(109, 'Ivy Taylor', 986, '2020-02-11', 'Dallas'), 
(110, 'Jack Anderson', 876, '2022-11-30', 'San Jose'), 
(111, 'Karen Thomas', 321, '2021-07-16', 'Austin'), 
(112, 'Liam Jackson', 986, '2023-04-21', 'Fort Worth'), 
(113, 'Mia White', 876, '2019-06-03', 'Columbus'), 
(114, 'Noah Harris', 321, '2020-12-10', 'Charlotte'), 
(115, 'Olivia Martin', 986, '2021-10-25', 'San Francisco'), 
(116, 'Paul Garcia', 876, '2023-07-18', 'Indianapolis'), 
(117, 'Quinn Martinez', 321, '2022-09-07', 'Seattle'), 
(118, 'Rachel Rodriguez', 986, '2020-01-15', 'Denver'), 
(119, 'Steve Clark', 876, '2021-03-19', 'Washington'), 
(120, 'Tina Lewis', 321, '2019-08-31', 'Boston'); 


CREATE TABLE EmployeeSalary ( 
EmpId INT, 
Project VARCHAR(50), 
Salary DECIMAL(10, 2), 
Variable DECIMAL(10, 2), 
FOREIGN KEY (EmpId) REFERENCES 
EmployeeDetails(EmpId) 
); 

INSERT INTO EmployeeSalary (EmpId, Project, Salary, Variable) 
VALUES 
(101, 'P1', 7500, 500), 
(102, 'P2', 9200, 700), 
(103, 'P1', 6700, 600), 
(104, 'P3', 8300, 900), 
(105, 'P2', 7800, 800), 
(106, 'P3', 9100, 1000), 
(107, 'P1', 6200, 400), 
(108, 'P2', 8800, 750), 
(109, 'P3', 9500, 1100), 
(110, 'P1', 7200, 650), 
(111, 'P2', 8700, 850), 
(112, 'P3', 9300, 1200), 
(113, 'P1', 7900, 550), 
(114, 'P2', 6800, 450), 
(115, 'P3', 8400, 900), 
(116, 'P1', 7600, 500), 
(117, 'P2', 8900, 1000), 
(118, 'P3', 9200, 1100), 
(119, 'P1', 8100, 600), 
(120, 'P2', 8300, 750);

SELECT*FROM EmployeeDetails;
SELECT*FROM EmployeeSalary;

--SQL Query to fetch records that are present in one table but not in another table.
SELECT e.EmpId, e.FullName
FROM EmployeeDetails e
LEFT JOIN EmployeeSalary s ON e.EmpId = s.EmpId
WHERE s.EmpId IS NULL;

--Employees not working on any project
SELECT* FROM EmployeeDetails
WHERE EmpId NOT IN (SELECT EmpId FROM EmployeeSalary);

--SQL query to fetch all the Employees from EmployeeDetails who joined in the Year 2020.
SELECT*FROM EmployeeDetails
WHERE YEAR(DateOfJoining) = 2020;

--Fetch all employees from EmployeeDetails who have a salary record in EmployeeSalary.
SELECT *
FROM EmployeeDetails e
INNER JOIN EmployeeSalary s 
ON e.EmpId = s.EmpId;

--Write an SQL query to fetch a project-wise count of employees.
SELECT Project, COUNT(EmpId) AS EmployeeCount
FROM EmployeeSalary
GROUP BY Project;

--Fetch employee names and salaries even if the salary value is not present for the employee. 
SELECT e.FullName, s.Salary
FROM EmployeeDetails e
LEFT JOIN EmployeeSalary s ON e.EmpId = s.EmpId;

--Write an SQL query to fetch all the Employees who are also managers. 
SELECT DISTINCT e.EmpId, e.FullName
FROM EmployeeDetails e
WHERE e.EmpId IN (SELECT DISTINCT ManagerId FROM EmployeeDetails);

--Write an SQL query to fetch duplicate records from EmployeeDetails. 
SELECT FullName, City, COUNT(*)
FROM EmployeeDetails
GROUP BY FullName, City
HAVING COUNT(*) > 1;

--Write an SQL query to fetch only odd rows from the table.
SELECT *
FROM (
    SELECT *, ROW_NUMBER() OVER (ORDER BY EmpId) AS row_num
    FROM EmployeeDetails
) t
WHERE t.row_num % 2 = 1;

--Write a query to find the 3rd highest salary from a table without top or limit keyword.
SELECT DISTINCT Salary
FROM EmployeeSalary s1
WHERE 2 = (
    SELECT COUNT(DISTINCT Salary)
    FROM EmployeeSalary s2
    WHERE s2.Salary > s1.Salary
)

--Employees working under Manager with id = 986
select* from EmployeeDetails;

SELECT EmpId, FullName
FROM EmployeeDetails
WHERE ManagerId = 986;

--Different projects available in EmployeeSalary
SELECT DISTINCT Project
FROM EmployeeSalary;

--Count of employees working in project 'P1'
SELECT COUNT(EmpId) AS EmployeeCount
FROM EmployeeSalary
WHERE Project = 'P1';

--Maximum, Minimum, and Average salary
SELECT 
    MAX(Salary) AS MaxSalary,
    MIN(Salary) AS MinSalary,
    AVG(Salary) AS AvgSalary
FROM EmployeeSalary;

--Employees with salary between 9000 and 15000
SELECT EmpId, Salary
FROM EmployeeSalary
WHERE Salary BETWEEN 9000 AND 15000;

--Employees who live in Toronto and work under ManagerId = 321
SELECT EmpId, FullName, City
FROM EmployeeDetails
WHERE City = 'Toronto' AND ManagerId = 321;

--Employees who live in California OR work under ManagerId = 321
SELECT EmpId, FullName, City, ManagerId
FROM EmployeeDetails
WHERE City = 'California' OR ManagerId = 321;

--Employees who work on projects other than P1
SELECT EmpId, Project
FROM EmployeeSalary
WHERE Project <> 'P1';

--Total salary of each employee (Salary + Variable)
SELECT EmpId, (Salary + Variable) AS TotalSalary
FROM EmployeeSalary;

--Employees whose name begins with any 2 chars + 'hn' + anything
SELECT EmpId, FullName
FROM EmployeeDetails
WHERE FullName LIKE '__hn%';

--Fetch all EmpIds present in either of the tables (Union)
SELECT EmpId FROM EmployeeDetails
UNION
SELECT EmpId FROM EmployeeSalary;

--Fetch common records between two tables
SELECT e.EmpId
FROM EmployeeDetails e
INNER JOIN EmployeeSalary s ON e.EmpId = s.EmpId;

--Fetch records present in one table but not in another
SELECT e.EmpId
FROM EmployeeDetails e
LEFT JOIN EmployeeSalary s ON e.EmpId = s.EmpId
WHERE s.EmpId IS NULL;

--EmpIds present in both tables
SELECT e.EmpId
FROM EmployeeDetails e
JOIN EmployeeSalary s ON e.EmpId = s.EmpId;

--EmpIds present in EmployeeDetails but not in EmployeeSalary
SELECT e.EmpId
FROM EmployeeDetails e
LEFT JOIN EmployeeSalary s ON e.EmpId = s.EmpId
WHERE s.EmpId IS NULL;

--Fetch employee full names and replace the space
SELECT REPLACE(FullName, ' ', '_') AS ModifiedName
FROM EmployeeDetails;

--Fetch the position of a given character in a field
SELECT
  FullName,
  CHARINDEX('son', FullName) AS Position
FROM EmployeeDetails;

--Display both EmpId and ManagerId together
SELECT CONCAT(EmpId, '-', ManagerId) AS EmpId_ManagerId
FROM EmployeeDetails;

--Fetch only the first name (before space)
SELECT SUBSTRING(FullName, 1, CHARINDEX(' ', FullName) - 1) AS FirstName
FROM EmployeeDetails;

--Uppercase employee name and lowercase city
SELECT UPPER(FullName) AS EmployeeName,
       LOWER(City) AS EmployeeCity
FROM EmployeeDetails;

--Count of total occurrences of a particular character (n) in FullName
SELECT SUM(LEN(FullName) - LEN(REPLACE(FullName, 'n', ''))) AS TotalOccurrences
FROM EmployeeDetails;

--Update employee names by removing leading & trailing spaces
UPDATE EmployeeDetails
SET FullName = LTRIM(RTRIM(FullName));

SELECT* FROM EmployeeDetails;

--Employees not working on any project
SELECT e.EmpId, e.FullName
FROM EmployeeDetails e
LEFT JOIN EmployeeSalary s ON e.EmpId = s.EmpId
WHERE s.EmpId IS NULL;

--Employees having salary between 5000 and 10000
SELECT e.EmpId, e.FullName, s.Salary
FROM EmployeeDetails e
JOIN EmployeeSalary s ON e.EmpId = s.EmpId
WHERE s.Salary BETWEEN 5000 AND 10000;

--Current Date-Time
SELECT GETDATE() AS CurrentDateTime; 

--Employees who joined in the year 2020
SELECT *
FROM EmployeeDetails
WHERE YEAR(DateOfJoining) = 2020;

--Employees who have a salary record
SELECT e.EmpId, e.FullName, s.Salary
FROM EmployeeDetails e
INNER JOIN EmployeeSalary s ON e.EmpId = s.EmpId;

--Project-wise count of employees (descending)
SELECT s.Project, COUNT(s.EmpId) AS EmployeeCount
FROM EmployeeSalary s
GROUP BY s.Project
ORDER BY EmployeeCount DESC;

--Employee names and salary records (even if salary missing)
SELECT e.EmpId, e.FullName, s.Salary
FROM EmployeeDetails e
LEFT JOIN EmployeeSalary s ON e.EmpId = s.EmpId;

