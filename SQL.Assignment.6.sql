create database assignment6;
use assignment6;

CREATE TABLE EmployeeDetail (
    EmployeeID INT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Salary INT,
    JoiningDate DATETIME,
    Department VARCHAR(50),
    Gender VARCHAR(10)
);

INSERT INTO EmployeeDetail (EmployeeID, FirstName, LastName, Salary, JoiningDate, Department, Gender)
VALUES
(1, 'Vikas', 'Ahlawat', 600000, '2013-02-12 11:16:00', 'IT', 'Male'),
(2, 'nikita', 'Jain', 530000, '2013-02-14 11:16:00', 'HR', 'Female'),
(3, 'Ashish', 'Kumar', 1000000, '2013-02-14 11:16:00', 'IT', 'Male'),
(4, 'Nikhil', 'Sharma', 480000, '2013-02-15 11:16:00', 'HR', 'Male'),
(5, 'anish', 'kadian', 500000, '2013-02-16 11:16:00', 'Paroll', 'Male');


--Get all employee details
SELECT* from EmployeeDetail;

--Get only "FirstName" column
select firstname from EmployeeDetail;

--Get FirstName in upper case as "First Name"
select upper(FirstName) as "First Name" from EmployeeDetail;

--Combine FirstName and LastName as "Name"
SELECT FirstName + ' ' + LastName AS Name FROM EmployeeDetail;

--Name is "Vikas"
SELECT * FROM EmployeeDetail
WHERE FirstName ='VIKAS';

--FirstName starts with 'a'
SELECT * FROM EmployeeDetail WHERE FirstName LIKE 'a%';

--FirstName ends with 'h'
SELECT * FROM EmployeeDetail WHERE FirstName LIKE '%h';

--FirstName starts with a letter between 'a' and 'p'
SELECT * FROM EmployeeDetail WHERE FirstName between 'a' and 'p';

--Gender ends with 'le' and is 4 letters
SELECT * FROM EmployeeDetail WHERE Gender LIKE '_le';

--FirstName starts with 'A' and has 5 letters
SELECT * FROM EmployeeDetail WHERE FirstName LIKE 'A____';

--FirstName contains '%' character
SELECT * FROM EmployeeDetail WHERE FirstName LIKE '%';

--Get all unique departments
SELECT DISTINCT Department FROM EmployeeDetail;

--Highest Salary
SELECT MAX(Salary) AS HighestSalary FROM EmployeeDetail;

--Lowest Salary
SELECT MIN(Salary) AS LowestSalary FROM EmployeeDetail;

--JoiningDate in "dd mmm yyyy" format
SELECT FORMAT(JoiningDate, 'dd MMM yyyy') AS FormattedDate FROM EmployeeDetail;

--JoiningDate in "yyyy/mm/dd" format
SELECT FORMAT(JoiningDate, 'yyyy/MM/dd') AS FormattedDate FROM EmployeeDetail;

--Show only time part of JoiningDate
SELECT FORMAT(JoiningDate, 'HH:mm:ss') AS TimePart FROM EmployeeDetail;

--Year part of JoiningDate
SELECT YEAR(JoiningDate) AS JoiningYear FROM EmployeeDetail;

--Month part of JoiningDate
SELECT MONTH(JOININGDATE) AS JOININGMONTH from EmployeeDetail;

--System date
SELECT GETDATE() AS SystemDate;

--UTC date
SELECT getutcDATE() AS utcDate;

--FirstName, current date, joining date, diff in months
SELECT 
    FirstName,
    GETDATE() AS CurrentDate,
    JoiningDate,
    DATEDIFF(MONTH, JoiningDate, GETDATE()) AS MonthDifference
FROM EmployeeDetail;

--FirstName, current date, joining date, diff in days
SELECT
FirstName,
    GETDATE() AS CurrentDate,
    JoiningDate,
    DATEDIFF(DAY, JoiningDate, GETDATE()) AS DayDifference
FROM EmployeeDetail;

--Employees joined in 2013
SELECT * FROM EmployeeDetail WHERE YEAR(JoiningDate) = 2013;

--Employees joined in January (month = 1)
SELECT * FROM EmployeeDetail WHERE MONTH(JoiningDate) = 1;

--Count of employees
SELECT COUNT(*) AS TotalEmployees FROM EmployeeDetail;

--Top 1 record
SELECT TOP 1 * FROM EmployeeDetail;

--First name is "Vikas", "Ashish", or "Nikhil"
SELECT * FROM EmployeeDetail 
WHERE FirstName IN ('Vikas', 'Ashish', 'Nikhil');

--First name NOT in "Vikas", "Ashish", "Nikhil"
SELECT * FROM EmployeeDetail 
WHERE FirstName  NOT IN ('Vikas', 'Ashish', 'Nikhil');

--Trim spaces from right side
SELECT RTRIM(FirstName) AS TrimmedFirstName FROM EmployeeDetail;

--Trim spaces from left side
SELECT LTRIM(FirstName) AS TrimmedFirstName FROM EmployeeDetail;

--Display Gender as M/F
SELECT FirstName,
       CASE 
           WHEN Gender = 'Male' THEN 'M'
           WHEN Gender = 'Female' THEN 'F'
       END AS Gender
FROM EmployeeDetail;

--Prefix "Hello" to FirstName
SELECT 'Hello ' + FirstName AS Greeting FROM EmployeeDetail;

--Salary > 600000
SELECT * FROM EmployeeDetail WHERE Salary > 600000;

--Salary < 700000
SELECT * FROM EmployeeDetail WHERE Salary <700000;

--Salary between 500000 and 600000
SELECT * FROM EmployeeDetail 
WHERE Salary BETWEEN 500000 AND 600000;



