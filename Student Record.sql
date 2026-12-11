--CREATE TABLE STUDENT DETAILS
CREATE TABLE student_details (student_id INT,
student_name VARCHAR(200),
department VARCHAR(200),
status VARCHAR(200))

DROP TABLE student_details

CREATE TABLE student_details (student_id INT PRIMARY KEY,
student_name VARCHAR(200),
department VARCHAR(200),
status VARCHAR(200))

--create grade table

CREATE TABLE grades( grade_id INT PRIMARY KEY,
student_id INT,
subject VARCHAR(100),
marks INT,
grade VARCHAR(10),
FOREIGN KEY (student_id) REFERENCES student_details(student_id))


--create table attendance

CREATE TABLE attendance(attendance_id INT PRIMARY KEY,
student_id INT,
total_classes INT,
attended_classes INT,
attendance_percentage DECIMAL(10,2),
FOREIGN KEY(student_id) REFERENCES student_details(student_id))

--Insert sample student records into the database.
INSERT INTO public.student_details(student_id,student_name,department,status)
VALUES(1,'Anju','IT','Active'),
(2,'Rahul','CSE','Active'),
(3,'Priya','ECE','Active'),
(4,'Amit','IT','Inactive'),
(5,'Sneha','CSE','Active')

SELECT * FROM public.student_details

INSERT INTO public.grades (grade_id,student_id,subject,marks, grade) VALUES
(101,1,'SQL',85,'A'),
(102,2,'SQL',72,'B'),
(103,3,'SQL',68,'C'),
(104,4,'SQL',55,'D'),
(105,5,'SQL',90,'A')

SELECT * FROM public.grades

INSERT INTO public.attendance (attendance_id,student_id,total_classes,attended_classes,attendance_percentage) VALUES
(201,1,100,82,82),
(202,2,100,76,76),
(203,3,100,70,70),
(204,4,100,60,60),
(205,5,100,90,90)
SELECT * FROM public.attendance

--update student grade based on exam result
UPDATE public.grades SET marks=82,grade='A' 
WHERE student_id = 2
UPDATE public.grades SET subject='JAVA' 
WHERE student_id=5
SELECT * FROM public.grades

--delete records of inactive students
--student_id in Grades and Attendance references the Students table through a foreign key. We must delete the dependent records first.
DELETE FROM public.attendance 
WHERE student_id IN (SELECT student_id FROM public.student_details 
WHERE status='Inactive')

DELETE FROM public.grades
WHERE student_id IN(SELECT student_id FROM public.student_details WHERE status='Inactive')

DELETE FROM public.student_details
WHERE status='Inactive'

--Retrieve students with attendance below 75%.
SELECT student_details.student_id,
student_details.student_name,
student_details.department,
attendance.attendance_percentage 
FROM student_details
JOIN public.attendance
ON student_details.student_id= attendance.student_id
WHERE attendance.attendance_percentage < 75    
