CREATE TABLE hr_data (
Employee_Name VARCHAR(400),
EMpID INT,
MarriedID INT,
MaritalStatusID INT,
GenderID INT,
EmpStatusID INT,
DeptID INT,
PerfScoreID INT,
FromDicersityJobFairID INT,
Salery INT,
Termd INT,
PositionID INT,
POSITION VARCHAR(500),
State VARCHAR(200),
DOB DATE,
Sex VARCHAR (100),
MaritalDesc VARCHAR(100),
CitizenDesc VARCHAR(300),
HispanicLatino VARCHAR(100),
RaceDesc VARCHAR(500),
DateofHire date,
EmploymentStatus VARCHAR(500),
Department VARCHAR(300),
ManagerName VARCHAR(400),
ManagerID INT,
RecruitmentSource VARCHAR(400),
PerformanceScore VARCHAR(300),
Absences INT)

COPY hr_data
FROM 'C:/HRData.csv'
WITH (FORMAT CSV,
HEADER TRUE,
DELIMITER ',',
ENCODING 'win1252')

SELECT * FROM public.hr_data

--1.	Find the highest, lowest, and average salary in the company.
SELECT max(salery) AS highest_salary,
min(salery) AS lowest_salary,
round(avg(salery),2) AS average_salary
FROM public.hr_data

--2.	Calculate department-wise salary statistics.
SELECT department ,
COUNT(*) AS total_employees,
MAX(salery) AS highest_salary,
MIN(salery) AS lowest_salary,
ROUND(AVG(salery), 2) AS average_salary
FROM public.hr_data
GROUP BY department
ORDER BY average_salary DESC;

--3.	Rank departments based on average salary
SELECT department,ROUND(AVG(salery), 2) AS avg_salary,
DENSE_RANK() OVER (ORDER BY AVG(salery) DESC ) AS department_rank
FROM public.hr_data
GROUP BY department
ORDER BY department_rank

--4.	Identify departments with salary above company average.
SELECT department, avg( salery) AS department_average FROM public.hr_data
GROUP BY department
HAVING avg(salery) > (SELECT avg(salery) FROM hr_data)

