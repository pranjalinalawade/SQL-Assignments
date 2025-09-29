CREATE DATABASE MyUniversity;
use MyUniversity;

CREATE TABLE College_Table (
    College_ID INT PRIMARY KEY NOT NULL,
    College_Name VARCHAR(100) NOT NULL,
    College_Area VARCHAR(100) NOT NULL
);

CREATE TABLE Department_Table (
    Dept_ID INT PRIMARY KEY NOT NULL,
    Dept_Name VARCHAR(100) NOT NULL,
    Dept_Facility VARCHAR(100) NOT NULL,
    College_ID INT NOT NULL,
    FOREIGN KEY (College_ID) REFERENCES College_Table(College_ID)
);

CREATE TABLE Professor_Table (
    Professor_ID INT PRIMARY KEY NOT NULL,
    Professor_Name VARCHAR(100) NOT NULL,
    Professor_Subject VARCHAR(100) NOT NULL
);

CREATE TABLE Student_Table (
    Student_ID INT PRIMARY KEY NOT NULL,
    Student_Name VARCHAR(100) NOT NULL,
    Student_Stream VARCHAR(100) NOT NULL,
    Professor_ID INT NOT NULL,
    FOREIGN KEY (Professor_ID) REFERENCES Professor_Table(Professor_ID)
);

select* from College_Table;
select* from Department_Table;
select* from Professor_Table;
select* from Student_Table;

INSERT INTO College_Table VALUES
(1,'Everest College','North Hill'),
(2,'Riverdale Institute','River Bank'),
(3,'Sunrise University','Green Valley'),
(4,'Crescent College','Old Town'),
(5,'Horizon Institute','Seaside'),
(6,'Maplewood College','Central Park'),
(7,'Silver Oaks University','Mountain Side'),
(8,'Golden Gate Institute','Harbor Area'),
(9,'Redwood College','Forest Edge'),
(10,'Blue Horizon College','Lakeside');

INSERT INTO Department_Table VALUES
(201,'Information Technology','Computer Labs',1),
(202,'Mechanical Engineering','Workshop Facility',2),
(203,'Civil Engineering','Survey Lab',3),
(204,'Electrical Engineering','Power Lab',4),
(205,'Fine Arts','Art Studio',5),
(206,'Business Administration','Conference Halls',6),
(207,'Law','Moot Court',7),
(208,'Medicine','Anatomy Lab',8),
(209,'Nursing','Clinical Facility',9),
(210,'Sports Science','Gym & Field',10);

INSERT INTO Professor_Table VALUES
(1,'Henry Carter','Information Technology'),
(2,'Linda Green','Mechanical Engineering'),
(3,'Samuel Lee','Civil Engineering'),
(4,'Patricia White','Electrical Engineering'),
(5,'George Harris','Fine Arts'),
(6,'Karen Adams','Business Administration'),
(7,'William Scott','Law'),
(8,'Barbara Young','Medicine'),
(9,'Charles King','Nursing'),
(10,'Nancy Hill','Sports Science');

INSERT INTO Student_Table VALUES
(1,'Ravi Kumar','Information Technology',1),
(2,'Meena Iyer','Mechanical Engineering',2),
(3,'Sahil Ahmed','Civil Engineering',3),
(4,'Pooja Malhotra','Electrical Engineering',4),
(5,'Vikram Joshi','Fine Arts',5),
(6,'Neha Desai','Business Administration',6),
(7,'Arjun Patel','Law',7),
(8,'Priya Menon','Medicine',8),
(9,'Karan Singh','Nursing',9),
(10,'Divya Sharma','Sports Science',10);

--Give the information of College_ID and College_name from College_Table 
SELECT College_ID, College_Name 
FROM College_Table;

--Show  Top 5 rows from Student table. 
select top 5*
from Student_Table;

--What is the name of  professor  whose ID  is 5 
select professor_name
from Professor_Table
where Professor_ID='5';

--convert the name of the Professor into Upper case  
SELECT UPPER(Professor_Name) AS UpperCase_Name 
FROM Professor_Table;

--Show me the names of those students whose name is start with a 
SELECT Student_Name 
FROM Student_Table
WHERE Student_Name LIKE 'A%';

--Give the name of those colleges whose end with a 
SELECT College_Name 
FROM College_Table
WHERE College_Name LIKE '%a';

--Add one Salary Column in Professor_Table 
ALTER TABLE Professor_Table 
ADD Salary DECIMAL(10,2);

select* from Professor_Table;

--Add one Contact Column in Student_table
ALTER TABLE Student_Table 
ADD Contact VARCHAR(15);

select* from Student_Table;

--Find the total Salary of Professor  
SELECT SUM(Salary) AS Total_Salary 
FROM Professor_Table;

--Change datatype of any one column of any one Table 
ALTER TABLE College_Table 
ALTER COLUMN College_Area TEXT;

-- Show first 5 records from Students table and Professor table combined
SELECT TOP 5 Student_ID AS ID, Student_Name AS Name
FROM Student_Table
UNION
SELECT TOP 5 Professor_ID, Professor_Name
FROM Professor_Table;

--Apply Inner Join on all 4 tables
SELECT s.Student_ID, s.Student_Name, s.Student_Stream,
       p.Professor_Name, p.Professor_Subject,
       d.Dept_Name, d.Dept_Facility,
       c.College_Name, c.College_Area
FROM Student_Table s
INNER JOIN Professor_Table p 
    ON s.Professor_ID = p.Professor_ID
INNER JOIN Department_Table d 
    ON d.College_ID = p.Professor_ID  -- This needs real relation, see note
INNER JOIN College_Table c 
    ON d.College_ID = c.College_ID;

--Show Some null values from Department table and Professor table. 
SELECT d.Dept_ID, d.Dept_Name, 
       p.Professor_ID, p.Professor_Name
FROM Department_Table d
LEFT JOIN Professor_Table p 
    ON d.Dept_ID = p.Professor_ID; 

--Create a View from College Table  and give those records whose college name starts with C 
CREATE VIEW CollegesStartingWithC 
AS
SELECT *
FROM College_Table
WHERE College_Name LIKE 'C%';

SELECT * FROM CollegesStartingWithC;

